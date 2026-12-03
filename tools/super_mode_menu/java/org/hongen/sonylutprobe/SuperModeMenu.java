package org.hongen.sonylutprobe;

import android.app.Activity;
import android.widget.Toast;

import java.lang.reflect.Method;

/**
 * Page1 menu rows for the native scene/DRO/HDR modes.
 *
 * Each row is a normal SET_VALUE item. The item id is stable and the label is
 * resolved through RicohHook.getFilterName, so the native page list can scroll
 * and show all modes instead of a single custom overlay. Applying is delayed
 * until the native menu has closed, matching the APS-C menu row pattern.
 */
public final class SuperModeMenu {
    private static final String PREFIX = "SuperMode_";

    private static final String[][] MODES = {
            {"SuperMode_Off", "关闭特殊模式", "off"},
            {"SuperMode_NightHandheld", "夜景·手持", "scene:hand_held_twilight"},
            {"SuperMode_NightHighSens", "夜景·高感", "scene:high-sensitivity"},
            {"SuperMode_NightTwilight", "夜景·黄昏", "scene:twilight"},
            {"SuperMode_HdrBacklight", "HDR·背光修正", "scene:back-light"},
            {"SuperMode_HdrAuto", "HDR·自动", "hdr:HdrAuto"},
            {"SuperMode_DroAuto", "DRO·自动", "dro:DroAuto"},
            {"SuperMode_DroL2", "DRO·Lv2", "dro:DroL2"},
            {"SuperMode_DroL3", "DRO·Lv3", "dro:DroL3"},
            {"SuperMode_DroL4", "DRO·Lv4", "dro:DroL4"},
            {"SuperMode_Portrait", "人像·柔肤", "scene:soft-skin"},
    };

    private SuperModeMenu() {}

    public static boolean isMode(String id) {
        return id != null && id.startsWith(PREFIX);
    }

    public static String label(String id) {
        int index = index(id);
        return index < 0 ? null : MODES[index][1];
    }

    private static int index(String id) {
        if (id == null) return -1;
        for (int i = 0; i < MODES.length; i++) {
            if (MODES[i][0].equals(id)) return i;
        }
        return -1;
    }

    public static void applyDelayed(final String id) {
        final int index = index(id);
        if (index < 0) return;
        Thread worker = new Thread(new Runnable() {
            public void run() {
                try {
                    Thread.sleep(1200L);
                    Activity activity = activity();
                    String result;
                    try {
                        Class<?> type = Class.forName("org.hongen.sonylutprobe.SuperNativeModes");
                        Method apply = type.getDeclaredMethod("applyNative", String.class);
                        apply.setAccessible(true);
                        result = String.valueOf(apply.invoke(null, MODES[index][2]));
                    } catch (Throwable failure) {
                        result = "失败: " + failure;
                    }
                    if (activity != null) toast(activity, "特殊模式: " + result);
                } catch (Throwable ignored) {}
            }
        }, "super-mode-menu");
        worker.setDaemon(true);
        worker.start();
    }

    private static Activity activity() {
        try {
            Class<?> type = Class.forName("org.hongen.sonylutprobe.SuperActivity");
            return (Activity) type.getMethod("get").invoke(null);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static void toast(Activity activity, String text) {
        try {
            Toast.makeText(activity, text, Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {}
    }
}
