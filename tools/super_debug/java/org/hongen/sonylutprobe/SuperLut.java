package org.hongen.sonylutprobe;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Environment;
import android.widget.Toast;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/**
 * Session/global true-3D-LUT mode.
 *
 * The native engine from the Film Camera project applies the selected .cube to
 * a JPEG after the camera has saved it. The camera itself keeps its normal
 * shooting path; the output is written next to the original as
 * NAME_LUT.JPG. This is intentionally a post-capture stills feature; 3D LUT
 * per video frame is not attempted here.
 */
public final class SuperLut {
    private static final String PREF = "super_lut";
    private static final String KEY_ASSET = "asset";
    private static final String KEY_NAME = "name";
    private static volatile boolean running;
    private static volatile boolean resumed;
    private static volatile Thread watcher;
    private static volatile Activity activity;
    private static volatile String cubePath;
    private static volatile String lutName;
    private static volatile long startedAt;
    private static final Set<String> processed = new HashSet<String>();
    private static final Map<String, Long> firstSeen = new HashMap<String, Long>();
    private static final Map<String, Long> lastSize = new HashMap<String, Long>();

    private SuperLut() {}

    public static void resume(Activity current) {
        if (resumed) return;
        resumed = true;
        try {
            SharedPreferences prefs = current.getSharedPreferences(PREF, Context.MODE_PRIVATE);
            String asset = prefs.getString(KEY_ASSET, "");
            String name = prefs.getString(KEY_NAME, "");
            if (asset.length() > 0) start(current, asset, name.length() > 0 ? name : asset);
        } catch (Throwable ignored) {}
    }

    public static void selectCurrent(String id) {
        Activity activity = menuActivity();
        if (activity == null || id == null || !id.startsWith("lut:")) return;
        String asset = id.substring(4);
        select(activity, "LUT·" + asset, asset);
    }

    /** The combined build captures the Activity in its own holder; keep this
     * class free of a compile-time reference so the same source still works in
     * the legacy SuperDebug build. */
    private static Activity menuActivity() {
        try {
            Class<?> type = Class.forName("org.hongen.sonylutprobe.SuperActivity");
            return (Activity) type.getMethod("get").invoke(null);
        } catch (Throwable ignored) {
            try {
                Class<?> legacy = Class.forName("org.hongen.sonylutprobe.SuperDebug");
                return (Activity) legacy.getMethod("currentActivity").invoke(null);
            } catch (Throwable ignoredAgain) {
                return null;
            }
        }
    }

    private static void diag(String message) {
        try {
            Class<?> type = Class.forName("org.hongen.sonylutprobe.SuperLog");
            type.getMethod("log", String.class).invoke(null, message);
        } catch (Throwable ignored) {}
    }

    public static void select(Activity current, String displayName, String asset) {
        activity = current;
        try {
            File dir = new File(current.getFilesDir(), "lut");
            if (!dir.isDirectory() && !dir.mkdirs()) throw new IllegalStateException("lut dir");
            File cube = new File(dir, asset);
            if (!cube.isFile() || cube.length() == 0) copyAsset(current, "lut/" + asset, cube);
            cubePath = cube.getAbsolutePath();
            lutName = displayName;
            SharedPreferences prefs = current.getSharedPreferences(PREF, Context.MODE_PRIVATE);
            prefs.edit().putString(KEY_ASSET, asset).putString(KEY_NAME, displayName).commit();
            resetCameraFilter();
            startWatcher(current);
            toast(current, "LUT 已开启: " + displayName + "\n拍摄后生成 _LUT.JPG");
        } catch (Throwable failure) {
            toast(current, "LUT 开启失败: " + failure);
        }
    }

    public static void stop() {
        running = false;
        Thread thread = watcher;
        watcher = null;
        if (thread != null) thread.interrupt();
        firstSeen.clear();
        lastSize.clear();
        processed.clear();
    }

    public static void stopAndClear(Activity current) {
        stop();
        cubePath = null;
        lutName = null;
        if (current != null) {
            try {
                current.getSharedPreferences(PREF, Context.MODE_PRIVATE).edit()
                        .remove(KEY_ASSET).remove(KEY_NAME).commit();
            } catch (Throwable ignored) {}
        }
    }

    private static void start(Activity current, String asset, String name) {
        activity = current;
        try {
            File dir = new File(current.getFilesDir(), "lut");
            if (!dir.isDirectory() && !dir.mkdirs()) return;
            File cube = new File(dir, asset);
            if (!cube.isFile() || cube.length() == 0) copyAsset(current, "lut/" + asset, cube);
            cubePath = cube.getAbsolutePath();
            lutName = name;
            startWatcher(current);
        } catch (Throwable ignored) {}
    }

    private static void startWatcher(Activity current) {
        stop();
        running = true;
        startedAt = System.currentTimeMillis();
        final Activity owner = current;
        Thread thread = new Thread(new Runnable() {
            public void run() { loop(owner); }
        }, "super-lut");
        thread.setDaemon(true);
        watcher = thread;
        thread.start();
    }

    private static void loop(Activity owner) {
        while (running) {
            try {
                scan(owner);
                Thread.sleep(1200L);
            } catch (InterruptedException stop) {
                break;
            } catch (Throwable failure) {
                android.util.Log.w("SuperLut", "scan", failure);
            }
        }
    }

    private static void scan(Activity owner) {
        File sd = Environment.getExternalStorageDirectory();
        if (sd == null) return;
        List<File> files = new ArrayList<File>();
        collect(new File(sd, "DCIM"), 0, files);
        long now = System.currentTimeMillis();
        for (File file : files) {
            String name = file.getName().toLowerCase(Locale.US);
            if (!(name.endsWith(".jpg") || name.endsWith(".jpeg"))) continue;
            if (name.contains("_lut")) continue;
            String path = file.getAbsolutePath();
            if (processed.contains(path)) continue;
            long modified = file.lastModified();
            if (modified < startedAt - 3000L) continue;
            Long seen = firstSeen.get(path);
            long size = file.length();
            Long previous = lastSize.get(path);
            if (seen == null || previous == null || previous.longValue() != size) {
                firstSeen.put(path, Long.valueOf(now));
                lastSize.put(path, Long.valueOf(size));
                continue;
            }
            if (now - seen.longValue() < 2200L || size <= 0) continue;
            processed.add(path);
            process(owner, file);
        }
    }

    private static void collect(File dir, int depth, List<File> out) {
        if (dir == null || depth > 6) return;
        File[] children;
        try { children = dir.listFiles(); } catch (Throwable ignored) { return; }
        if (children == null) return;
        for (File child : children) {
            if (child.isDirectory()) collect(child, depth + 1, out);
            else out.add(child);
        }
    }

    private static void process(Activity owner, File input) {
        String path = input.getAbsolutePath();
        String base = path.substring(0, path.lastIndexOf('.'));
        File output = new File(base + "_LUT.JPG");
        if (output.isFile() && output.length() > 0) return;
        long engine = 0;
        try {
            if (cubePath == null) throw new IllegalStateException("未选择 LUT（请先在胶片菜单选择 LUT· 条目）");
            diag("lut start " + input.getName());
            toast(owner, "LUT 处理中，请等待…");
            engine = Native.create(cubePath, 1);
            if (engine == 0) throw new IllegalStateException("LUT engine");
            String result;
            try {
                result = Native.filePipelined(engine, path, output.getAbsolutePath(), 1, true);
            } catch (Throwable first) {
                diag("lut pipelined fail " + input.getName() + ": " + first);
                result = Native.file(engine, path, output.getAbsolutePath(), 1, true);
            }
            android.util.Log.i("SuperLut", "applied " + input.getName() + " -> " + result);
            diag("lut done " + input.getName() + " -> " + result);
            toast(owner, "LUT 完成: " + output.getName());
        } catch (Throwable failure) {
            android.util.Log.w("SuperLut", "apply_failed " + input.getName(), failure);
            diag("lut fail " + input.getName() + ": " + failure);
            toast(owner, "LUT 失败，请查看 调试→运行日志");
        } finally {
            if (engine != 0) {
                try { Native.destroy(engine); } catch (Throwable ignored) {}
            }
        }
    }

    private static void resetCameraFilter() {
        try {
            Class<?> controllerType = Class.forName(
                    "com.yuki.imaging.app.pictureeffectplus.shooting.camera.PictureEffectPlusController");
            Object controller = controllerType.getMethod("getInstance").invoke(null);
            Class<?> hook = Class.forName(
                    "com.yuki.imaging.app.pictureeffectplus.shooting.camera.RicohHook");
            hook.getMethod("resetHook", controllerType, android.util.Pair.class)
                    .invoke(null, controller, null);
        } catch (Throwable ignored) {}
    }

    private static void copyAsset(Activity current, String asset, File output) throws Exception {
        InputStream input = current.getAssets().open(asset);
        File parent = output.getParentFile();
        if (parent != null && !parent.isDirectory() && !parent.mkdirs())
            throw new IllegalStateException("lut dir");
        OutputStream out = new FileOutputStream(output);
        try {
            byte[] buffer = new byte[64 * 1024];
            int n;
            while ((n = input.read(buffer)) != -1) out.write(buffer, 0, n);
        } finally {
            try { input.close(); } catch (Throwable ignored) {}
            try { out.close(); } catch (Throwable ignored) {}
        }
    }

    private static void toast(Activity owner, final String text) {
        if (owner == null) return;
        owner.runOnUiThread(new Runnable() {
            public void run() {
                try { Toast.makeText(activity, text, Toast.LENGTH_LONG).show(); }
                catch (Throwable ignored) {}
            }
        });
    }
}
