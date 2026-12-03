package org.hongen.sonylutprobe;

import android.content.Context;
import android.os.Environment;
import android.util.Log;

import java.io.File;
import java.io.FileOutputStream;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * On-camera event and crash log.
 *
 * The A7R2 logcat ring buffer is lost when the body powers off, so a crash on
 * a menu key leaves nothing to inspect. Append lifecycle/key/menu events and
 * the full uncaught stack trace to the SD card. Keep the file small so the
 * camera can always write it, and fall back to the app external files dir when
 * the SD root is not available.
 */
public final class SuperEventLog {
    private static final long MAX_BYTES = 256L * 1024L;
    private static File events;
    private static File crashes;
    private static volatile boolean installed;

    private SuperEventLog() {}

    public static synchronized void install(Context context) {
        if (installed || context == null) return;
        installed = true;
        try {
            File dir = Environment.getExternalStorageDirectory();
            if (dir == null || !dir.isDirectory()) dir = context.getExternalFilesDir(null);
            if (dir == null) dir = context.getFilesDir();
            if (dir == null) return;
            events = new File(dir, "A7R2SuperCamera-EVENTS.log");
            crashes = new File(dir, "A7R2SuperCamera-CRASH.log");
            final Thread.UncaughtExceptionHandler previous =
                    Thread.getDefaultUncaughtExceptionHandler();
            Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
                public void uncaughtException(Thread thread, Throwable error) {
                    log("CRASH thread=" + thread.getName() + " " + error);
                    writeCrash(thread, error);
                    if (previous != null) previous.uncaughtException(thread, error);
                    else {
                        android.os.Process.killProcess(android.os.Process.myPid());
                        System.exit(10);
                    }
                }
            });
            // Never touch the SD card synchronously in Activity.onCreate: on
            // this body a slow card can stall the first frame and the menu.
            Thread warm = new Thread(new Runnable() {
                public void run() {
                    rotate(events);
                    log("install log=" + events.getAbsolutePath()
                            + " version=" + version(context));
                }
            }, "super-event-log");
            warm.setDaemon(true);
            warm.start();
        } catch (Throwable error) {
            Log.e("SuperEvent", "install", error);
        }
    }

    public static synchronized void log(String event) {
        try { Log.i("SuperEvent", event); } catch (Throwable ignored) {}
        append(events, event);
    }

    public static void logKey(String where, int scan, int code, int action) {
        log("key " + where + " scan=" + scan + " code=" + code + " action=" + action);
    }

    public static void logMenu(String event) {
        log("menu " + event);
    }

    public static void logMenuValue(String event, String value) {
        // Menu transitions can happen repeatedly while the UI is being laid
        // out. Keep these on logcat only; the crash file is reserved for the
        // uncaught handler so synchronous SD writes never stall the menu.
        try { Log.i("SuperEvent", "menu " + event + " value=" + value); }
        catch (Throwable ignored) {}
    }

    private static void writeCrash(Thread thread, Throwable error) {
        if (crashes == null) return;
        try {
            rotate(crashes);
            PrintWriter out = new PrintWriter(new FileOutputStream(crashes, true));
            try {
                out.println("==== " + now() + " ====");
                out.println("thread=" + thread.getName());
                error.printStackTrace(out);
                out.flush();
            } finally {
                out.close();
            }
        } catch (Throwable ignored) {}
    }

    private static synchronized void append(File file, String event) {
        if (file == null) return;
        try {
            FileOutputStream out = new FileOutputStream(file, true);
            try {
                out.write((now() + " " + event + "\n").getBytes("UTF-8"));
            } finally {
                out.close();
            }
        } catch (Throwable ignored) {}
    }

    private static void rotate(File file) {
        try {
            if (file != null && file.isFile() && file.length() > MAX_BYTES) {
                File old = new File(file.getParentFile(), file.getName() + ".old");
                if (old.exists()) old.delete();
                file.renameTo(old);
            }
        } catch (Throwable ignored) {}
    }

    private static String now() {
        return new SimpleDateFormat("MM-dd HH:mm:ss.SSS", Locale.US).format(new Date());
    }

    private static String version(Context context) {
        try {
            return context.getPackageManager()
                    .getPackageInfo(context.getPackageName(), 0).versionName;
        } catch (Throwable ignored) {
            return "?";
        }
    }
}
