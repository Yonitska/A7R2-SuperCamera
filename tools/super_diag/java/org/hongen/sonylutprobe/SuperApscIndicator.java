package org.hongen.sonylutprobe;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.lang.ref.WeakReference;
import java.util.Locale;

/** Small on-screen frame-mode label, movie mode only. State comes from the
 * camera's apsc-mode parameter; Fn toggling is handled by SuperMenuActions. */
public final class SuperApscIndicator {
    private static final long STATE_READ_INTERVAL = 2500L;
    private static final Handler HANDLER = new Handler(Looper.getMainLooper());
    private static WeakReference<Activity> activityRef = new WeakReference<Activity>(null);
    private static FrameLayout rootView;
    private static TextView label;
    private static String lastState = "";
    private static long lastRead;

    private SuperApscIndicator() {}

    /** Called for keys other than the Fn-based frame toggle. Never polls: the
     * label only appears/updates when the user actually interacts and the
     * camera is already in movie mode. */
    public static void onKey(Activity activity, KeyEvent event) {
        if (activity == null || event == null) return;
        if (event.getAction() != KeyEvent.ACTION_DOWN) return;
        activityRef = new WeakReference<Activity>(activity);
        if (!isMovieMode()) {
            hide();
            return;
        }
        if (lastState.length() == 0) refreshState(true);
        refresh(activity);
    }

    public static boolean isMovieMode() {
        try {
            Class<?> type = Class.forName("org.hongen.sonylutprobe.SuperApsc");
            Object value = type.getMethod("isMovieModeForMenu").invoke(null);
            return Boolean.TRUE.equals(value);
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static void refreshSoon(final Activity activity) {
        if (activity != null) activityRef = new WeakReference<Activity>(activity);
        HANDLER.postDelayed(new Runnable() {
            public void run() {
                Activity current = activityRef.get();
                if (current == null) return;
                if (!isMovieMode()) {
                    hide();
                    return;
                }
                refreshState(true);
                refresh(current);
            }
        }, 3200L);
    }

    private static void refreshState(boolean force) {
        long now = SystemClock.uptimeMillis();
        if (!force && now - lastRead < STATE_READ_INTERVAL) return;
        if (!force && isRecording() && lastState.length() > 0) return;
        lastRead = now;
        String state = readApscMode();
        if (state.length() > 0) lastState = state;
    }

    private static boolean isRecording() {
        try {
            Class<?> type = Class.forName(
                    "com.sony.imaging.app.base.shooting.movie.MovieShootingExecutor");
            Object value = type.getMethod("isMovieRecording").invoke(null);
            return Boolean.TRUE.equals(value);
        } catch (Throwable ignored) {
            return false;
        }
    }

    /** Authoritative source: the same PF condition the native APS-C widget uses. */
    private static String readApscMode() {
        try {
            Class<?> type = Class.forName(
                    "com.sony.imaging.app.base.shooting.camera.ApscModeController");
            Object controller = type.getMethod("getInstance").invoke(null);
            Object available = type.getMethod("isAvailable", String.class)
                    .invoke(controller, "apsc_mode_condition");
            if (Boolean.TRUE.equals(available)) {
                Object value = type.getMethod("getValue", String.class)
                        .invoke(controller, "apsc_mode_condition");
                if (value != null) {
                    return String.valueOf(value).trim().toLowerCase(Locale.US);
                }
            }
        } catch (Throwable ignored) {}
        try {
            Class<?> settingType = Class.forName(
                    "com.sony.imaging.app.base.shooting.camera.CameraSetting");
            Object setting = settingType.getMethod("getInstance").invoke(null);
            Object cameraEx = settingType.getMethod("getCamera").invoke(setting);
            Object camera = cameraEx.getClass().getMethod("getNormalCamera").invoke(cameraEx);
            Object parameters = camera.getClass().getMethod("getParameters").invoke(camera);
            Object value = parameters.getClass().getMethod("get", String.class)
                    .invoke(parameters, "apsc-mode");
            if (value == null) return "";
            return String.valueOf(value).trim().toLowerCase(Locale.US);
        } catch (Throwable ignored) {
            return "";
        }
    }

    /** Flip the label immediately so the display matches the key press even
     * before the camera reports the new state. */
    public static void expectToggle(Activity activity) {
        if (activity == null || !isMovieMode()) return;
        String current = lastState;
        if (current.length() == 0) current = readApscMode();
        String next = "";
        if ("on".equals(current)) next = "off";
        else if ("off".equals(current)) next = "on";
        if (next.length() == 0) return;
        lastState = next;
        lastRead = 0;
        refresh(activity);
    }

    private static void refreshSoon2() {
        HANDLER.postDelayed(new Runnable() {
            public void run() {
                Activity current = activityRef.get();
                if (current == null) return;
                if (!isMovieMode()) {
                    hide();
                    return;
                }
                refreshState(true);
                refresh(current);
            }
        }, 2600L);
    }

    private static void refresh(Activity activity) {
        if (activity == null || activity.isFinishing()) {
            hide();
            return;
        }
        ensureView(activity);
        if (rootView == null) return;
        rootView.setVisibility(View.VISIBLE);
        if (label != null) {
            String text;
            if ("on".equals(lastState)) text = "APS-C";
            else if ("off".equals(lastState)) text = "全画幅";
            else text = "画幅";
            label.setText(text);
        }
    }

    private static void hide() {
        if (rootView != null) rootView.setVisibility(View.GONE);
    }

    private static void ensureView(Activity activity) {
        if (rootView != null && rootView.getParent() != null) return;
        try {
            float density = activity.getResources().getDisplayMetrics().density;
            FrameLayout root = new FrameLayout(activity);
            TextView text = new TextView(activity);
            text.setTextColor(Color.WHITE);
            text.setTextSize(14);
            text.setGravity(Gravity.CENTER);
            GradientDrawable background = new GradientDrawable();
            background.setColor(0x66000000);
            background.setCornerRadius(6 * density);
            text.setBackground(background);
            text.setPadding((int) (8 * density), (int) (3 * density),
                    (int) (8 * density), (int) (3 * density));
            FrameLayout.LayoutParams params = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            params.leftMargin = (int) (8 * density);
            params.topMargin = (int) (44 * density);
            root.addView(text, params);
            activity.addContentView(root, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT));
            rootView = root;
            label = text;
        } catch (Throwable ignored) {
            rootView = null;
            label = null;
        }
    }
}
