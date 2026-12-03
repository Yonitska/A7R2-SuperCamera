package org.hongen.sonylutprobe;

import android.content.Context;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/** App-start bring-up: after the camera UI settles, turn Wi-Fi and ADB on.
 * Runs on a background thread so app startup is not blocked. */
public final class SuperBoot {
    private static volatile boolean started;

    private SuperBoot() {}

    public static void start(final Context context) {
        if (started || context == null) return;
        started = true;
        CrashLog.install();
        Thread thread = new Thread(new Runnable() {
            public void run() {
                try {
                    Thread.sleep(5000L);
                    Class<?> type = Class.forName("org.hongen.sonylutprobe.TweakTools");
                    Constructor<?> constructor = type.getDeclaredConstructor(Context.class);
                    constructor.setAccessible(true);
                    Object tools = constructor.newInstance(context);
                    Method statusMethod = type.getDeclaredMethod("readStatus");
                    statusMethod.setAccessible(true);
                    Object status = statusMethod.invoke(tools);
                    boolean wifi = fieldBool(status, "wifiEnabled");
                    boolean adb = fieldBool(status, "adbRunning");
                    SuperLog.log("boot wifi=" + wifi + " adb=" + adb);
                    if (!wifi) {
                        Method method = type.getDeclaredMethod("setWifiAndWait",
                                boolean.class, long.class);
                        method.setAccessible(true);
                        boolean ok = ((Boolean) method.invoke(tools, Boolean.TRUE,
                                Long.valueOf(15000L))).booleanValue();
                        SuperLog.log("boot wifi on=" + ok);
                    }
                    if (!adb) {
                        Method method = type.getDeclaredMethod("setAdb", boolean.class);
                        method.setAccessible(true);
                        method.invoke(tools, Boolean.TRUE);
                        SuperLog.log("boot adb on");
                    }
                } catch (Throwable failure) {
                    SuperLog.log("boot fail " + failure);
                }
            }
        }, "super-boot");
        thread.setDaemon(true);
        thread.start();
    }

    private static boolean fieldBool(Object target, String name) throws Exception {
        Field field = target.getClass().getDeclaredField(name);
        field.setAccessible(true);
        return field.getBoolean(target);
    }
}
