package org.hongen.sonylutprobe;

import android.app.Activity;
import android.os.Environment;
import android.widget.Toast;

import java.io.File;
import java.io.FileOutputStream;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Date;
import java.util.Locale;

/** In-app diagnostics ring buffer. The camera cannot keep ADB on while the
 * PictureEffectPlus app runs, so the debug page shows this log on the LCD. */
public final class SuperLog {
    private static final int MAX = 400;
    private static final String[] LINES = new String[MAX];
    private static int head;
    private static int count;

    private SuperLog() {}

    public static synchronized void log(String message) {
        if (message == null) return;
        String stamp = new SimpleDateFormat("HH:mm:ss", Locale.US).format(new Date());
        String line = stamp + " " + message;
        try { android.util.Log.i("SuperCamera", line); } catch (Throwable ignored) {}
        LINES[head] = line;
        head = (head + 1) % MAX;
        if (count < MAX) count++;
    }

    public static synchronized String text() {
        StringBuilder out = new StringBuilder();
        int start = (head - count + MAX) % MAX;
        for (int i = 0; i < count; i++) {
            out.append(LINES[(start + i) % MAX]).append('\n');
        }
        return out.toString();
    }

    public static synchronized void clear() {
        Arrays.fill(LINES, null);
        head = 0;
        count = 0;
    }

    public static void key(int scan, int action) {
        log("key scan=" + scan + " action=" + action);
    }

    public static void http(String method, String path) {
        log("http " + method + " " + path);
    }

    public static void lutStart(Activity activity, String name) {
        log("lut start " + name);
        toast(activity, "LUT 处理中，请等待…");
    }

    public static void lutDone(Activity activity, String name) {
        log("lut done " + name);
        toast(activity, "LUT 完成: " + name);
    }

    public static void lutFail(Activity activity, String detail) {
        log("lut fail " + detail);
        toast(activity, "LUT 失败，请查看 调试→运行日志");
    }

    public static void export(Activity activity) {
        try {
            File root = new File(Environment.getExternalStorageDirectory(), "SONYLUT/DIAG");
            if (!root.isDirectory() && !root.mkdirs()) throw new IllegalStateException("目录不可写");
            File file = new File(root, "supercamera.log");
            FileOutputStream out = new FileOutputStream(file);
            try {
                out.write(text().getBytes("UTF-8"));
                out.getFD().sync();
            } finally {
                out.close();
            }
            toast(activity, "日志已导出: " + file.getAbsolutePath());
        } catch (Throwable failure) {
            toast(activity, "导出失败: " + failure);
        }
    }

    public static void toast(Activity activity, final String message) {
        if (activity == null) return;
        activity.runOnUiThread(new Runnable() {
            public void run() {
                try {
                    Toast.makeText(activity, message, Toast.LENGTH_LONG).show();
                } catch (Throwable ignored) {}
            }
        });
    }
}
