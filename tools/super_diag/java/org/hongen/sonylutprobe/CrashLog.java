package org.hongen.sonylutprobe;

import android.os.Environment;

import java.io.File;
import java.io.FileWriter;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/** Last-resort diagnostics: uncaught Java exceptions are written to
 * SONYLUT/DIAG/crash.txt before the camera app goes down. */
public final class CrashLog {
    private static volatile boolean installed;

    private CrashLog() {}

    public static synchronized void install() {
        if (installed) return;
        installed = true;
        final Thread.UncaughtExceptionHandler previous =
                Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
            public void uncaughtException(Thread thread, Throwable error) {
                write("thread " + thread.getName(), error);
                if (previous != null) previous.uncaughtException(thread, error);
            }
        });
    }

    public static void write(String note, Throwable error) {
        try {
            android.util.Log.e("SuperCamera", "crash " + note, error);
        } catch (Throwable ignored) {}
        try {
            File dir = new File(Environment.getExternalStorageDirectory(), "SONYLUT/DIAG");
            if (!dir.isDirectory() && !dir.mkdirs()) return;
            FileWriter out = new FileWriter(new File(dir, "crash.txt"), true);
            try {
                String stamp = new SimpleDateFormat("MM-dd HH:mm:ss", Locale.US)
                        .format(new Date());
                out.write("=== " + stamp + " " + note + "\n");
                StringWriter buffer = new StringWriter();
                error.printStackTrace(new PrintWriter(buffer));
                out.write(buffer.toString());
                out.write("\n");
            } finally {
                out.close();
            }
        } catch (Throwable ignored) {}
    }
}
