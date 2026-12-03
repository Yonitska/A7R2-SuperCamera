package org.hongen.sonylutprobe;

import android.app.Activity;
import android.hardware.Camera;
import android.view.KeyEvent;
import android.widget.Toast;

/**
 * APS-C / full-frame toggle through Sony's apsc-mode key.
 *
 * The native camera exposes the key through Camera.Parameters and
 * CameraEx$ParametersModifier.setApscMode(). Direct writes are tried first;
 * the modifier path is the firmware fallback. Readback is the only reliable
 * success check because the key is read-only in many parameter dumps.
 */
public final class SuperApsc {
    private static final String KEY = "apsc-mode";

    private SuperApsc() {}

    public static void toggle(final Activity activity) {
        if (activity == null) return;
        Thread worker = new Thread(new Runnable() {
            public void run() { apply(activity); }
        }, "super-apsc");
        worker.setDaemon(true);
        worker.start();
    }

    /** Left-key path used by the still-state handler when the exposure dial is
     * in movie mode. Photo mode must keep its native left-key behaviour. */
    public static boolean toggleInMovieMode(Activity activity) {
        if (activity == null || !isMovieMode()) return false;
        toggle(activity);
        return true;
    }

    /** Menu action: no Activity is passed through the native menu controller. */
    public static void toggleFromMenu() {
        Thread worker = new Thread(new Runnable() {
            public void run() { apply(null); }
        }, "super-apsc-menu");
        worker.setDaemon(true);
        worker.start();
    }

    /** Global fallback for movie standby: only when the camera reports a
     * movie exposure mode and no menu/playback overlay is active. */
    public static boolean handleLeft(Activity activity, KeyEvent event) {
        if (activity == null || event == null) return false;
        if (event.getAction() != KeyEvent.ACTION_DOWN || event.getRepeatCount() != 0) return false;
        int scan = event.getScanCode();
        int code = event.getKeyCode();
        if (!(scan == 105 || code == KeyEvent.KEYCODE_DPAD_LEFT)) return false;
        if (SuperPlaybackGuard.active() || !menuAddsState() || !isMovieMode()) return false;
        toggle(activity);
        return true;
    }

    private static boolean isMovieMode() {
        try {
            Class<?> type = Class.forName(
                    "com.sony.imaging.app.base.shooting.camera.ExposureModeController");
            Object controller = type.getMethod("getInstance").invoke(null);
            Object value = type.getMethod("getValue", String.class)
                    .invoke(controller, "ExposureMode");
            String mode = String.valueOf(value).toLowerCase(java.util.Locale.US);
            if (mode.contains("movie")) return true;
        } catch (Throwable ignored) {}
        try {
            Class<?> movie = Class.forName(
                    "com.sony.imaging.app.base.shooting.movie.MovieShootingExecutor");
            return Boolean.TRUE.equals(movie.getMethod("isMovieRecording").invoke(null));
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static boolean menuAddsState() {
        try {
            Class<?> type = Class.forName(
                    "com.yuki.imaging.app.pictureeffectplus.shooting.PictureEffectEEState");
            return type.getField("mMenuStateAdd").getBoolean(null);
        } catch (Throwable ignored) {
            return true;
        }
    }

    private static void apply(Activity activity) {
        try {
            Class<?> settingType = Class.forName(
                    "com.sony.imaging.app.base.shooting.camera.CameraSetting");
            Object setting = settingType.getMethod("getInstance").invoke(null);
            Object cameraEx = settingType.getMethod("getCamera").invoke(setting);
            Camera camera = (Camera) cameraEx.getClass().getMethod("getNormalCamera")
                    .invoke(cameraEx);
            String before = current(camera);
            String target = "on".equals(before) ? "off" : "on";
            boolean ok = false;
            Exception directError = null;
            try {
                Camera.Parameters parameters = camera.getParameters();
                parameters.set(KEY, target);
                camera.setParameters(parameters);
                ok = target.equals(current(camera));
            } catch (Exception failure) {
                directError = failure;
            }
            if (!ok) {
                try {
                    Object empty = cameraEx.getClass().getMethod("createEmptyParameters")
                            .invoke(cameraEx);
                    Object modifier = cameraEx.getClass().getMethod(
                            "createParametersModifier", Camera.Parameters.class)
                            .invoke(cameraEx, empty);
                    ((Camera.Parameters) empty).set("isEmptyParameters", "1");
                    modifier.getClass().getMethod("setApscMode", String.class)
                            .invoke(modifier, target);
                    try {
                        modifier.getClass().getMethod("tryIgnoreInhibit").invoke(modifier);
                    } catch (NoSuchMethodException ignored) {}
                    camera.setParameters((Camera.Parameters) empty);
                    ok = target.equals(current(camera));
                } catch (Exception failure) {
                    throw new IllegalStateException(
                            "direct=" + directError + " modifier=" + failure, failure);
                }
            }
            String actual = current(camera);
            String text = "on".equals(actual) ? "APS-C 模式" : "全画幅模式";
            if (!ok) text = "切换失败（当前 " + actual + "）";
            final String message = text;
            if (activity != null) activity.runOnUiThread(new Runnable() {
                public void run() {
                    try { Toast.makeText(activity, message, Toast.LENGTH_SHORT).show(); }
                    catch (Throwable ignored) {}
                }
            });
        } catch (Throwable failure) {
            final String message = "APS-C 切换失败: " + failure;
            if (activity != null) activity.runOnUiThread(new Runnable() {
                public void run() {
                    try { Toast.makeText(activity, message, Toast.LENGTH_LONG).show(); }
                    catch (Throwable ignored) {}
                }
            });
        }
    }

    private static String current(Camera camera) {
        try {
            String value = camera.getParameters().get(KEY);
            return value == null ? "" : value.trim().toLowerCase(java.util.Locale.US);
        } catch (Throwable ignored) {
            return "";
        }
    }
}
