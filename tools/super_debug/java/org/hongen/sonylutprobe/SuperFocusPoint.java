package org.hongen.sonylutprobe;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;

/**
 * Direct flexible-spot selector: Down opens it in still/movie standby.
 * Arrow keys or any dial move the point; OK commits; Back/MENU closes.
 * It writes through FocusAreaController so the camera keeps ownership of its
 * AF state instead of opening the menu just to move one point.
 */
public final class SuperFocusPoint {
    private static volatile Overlay overlay;

    private SuperFocusPoint() {}

    public static boolean handleKey(Activity activity, KeyEvent event) {
        Overlay panel = overlay;
        return panel != null && panel.handle(event);
    }

    public static void show(Activity activity) {
        if (activity == null) return;
        if (overlay != null) { overlay.close(); return; }
        Overlay panel = new Overlay(activity);
        overlay = panel;
        panel.show();
    }

    /** Global fallback for the state handler: only in idle shooting, never in
     * playback, menus, capture or another overlay. */
    public static boolean handleDown(Activity activity, KeyEvent event) {
        if (overlay != null || event == null) return false;
        if (event.getAction() != KeyEvent.ACTION_DOWN || event.getRepeatCount() != 0) return false;
        int scan = event.getScanCode();
        int code = event.getKeyCode();
        if (!(scan == 108 || code == KeyEvent.KEYCODE_DPAD_DOWN)) return false;
        if (SuperPlaybackGuard.active()) return false;
        if (!menuAddsState()) return false;
        Overlay panel = new Overlay(activity);
        overlay = panel;
        panel.show();
        return true;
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

    private static final class Overlay {
        private final Activity activity;
        private FrameLayout root;
        private TextView hint;
        private View box;
        private int x, y;
        private float density;

        Overlay(Activity activity) { this.activity = activity; }

        void show() {
            DisplayMetrics metrics = activity.getResources().getDisplayMetrics();
            density = metrics.density;
            x = readCoordinate("focus-point-x");
            y = readCoordinate("focus-point-y");
            root = new FrameLayout(activity);
            FrameLayout frame = new FrameLayout(activity);
            GradientDrawable border = new GradientDrawable();
            border.setColor(0x00000000);
            border.setStroke((int) (2 * density), 0xE6FFFFFF);
            border.setCornerRadius(4 * density);
            frame.setBackground(border);
            View dot = new View(activity);
            GradientDrawable dotBg = new GradientDrawable();
            dotBg.setShape(GradientDrawable.OVAL);
            dotBg.setColor(0xE6FFFFFF);
            dot.setBackground(dotBg);
            frame.addView(dot, new FrameLayout.LayoutParams(
                    (int) (4 * density), (int) (4 * density), Gravity.CENTER));
            box = frame;
            root.addView(box, new FrameLayout.LayoutParams(
                    (int) (48 * density), (int) (36 * density)));
            hint = new TextView(activity);
            hint.setTextColor(Color.WHITE);
            hint.setTextSize(15);
            hint.setGravity(Gravity.CENTER);
            GradientDrawable hintBg = new GradientDrawable();
            hintBg.setColor(0x99000000);
            hintBg.setCornerRadius(8 * density);
            hint.setBackground(hintBg);
            hint.setPadding((int) (12 * density), (int) (5 * density),
                    (int) (12 * density), (int) (5 * density));
            FrameLayout.LayoutParams hp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            hp.gravity = Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL;
            hp.bottomMargin = (int) (14 * density);
            root.addView(hint, hp);
            activity.addContentView(root, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            update();
        }

        void close() {
            try {
                if (root != null && root.getParent() instanceof ViewGroup)
                    ((ViewGroup) root.getParent()).removeView(root);
            } catch (Throwable ignored) {}
            root = null; hint = null; box = null; overlay = null;
        }

        boolean handle(KeyEvent event) {
            if (event.getAction() != KeyEvent.ACTION_DOWN) return true;
            int scan = event.getScanCode();
            int code = event.getKeyCode();
            if (code == KeyEvent.KEYCODE_BACK || code == KeyEvent.KEYCODE_MENU
                    || scan == 514 || scan == 0x202) {
                close();
                return true;
            }
            if (scan == 232 || code == KeyEvent.KEYCODE_DPAD_CENTER
                    || code == KeyEvent.KEYCODE_ENTER) {
                commit();
                close();
                return true;
            }
            int dx = 0, dy = 0;
            if (scan == 103 || code == KeyEvent.KEYCODE_DPAD_UP
                    || scan == 526 || scan == 529 || scan == 634) dy = -1;
            else if (scan == 108 || code == KeyEvent.KEYCODE_DPAD_DOWN
                    || scan == 525 || scan == 528 || scan == 635) dy = 1;
            else if (scan == 105 || code == KeyEvent.KEYCODE_DPAD_LEFT) dx = -1;
            else if (scan == 106 || code == KeyEvent.KEYCODE_DPAD_RIGHT) dx = 1;
            else return false;
            x = Math.max(-1000, Math.min(1000, x + dx * 100));
            y = Math.max(-1000, Math.min(1000, y + dy * 100));
            update();
            return true;
        }

        private void update() {
            if (root == null) return;
            int width = activity.getWindowManager().getDefaultDisplay().getWidth();
            int height = activity.getWindowManager().getDefaultDisplay().getHeight();
            int boxWidth = (int) (48 * density);
            int boxHeight = (int) (36 * density);
            int cx = width / 2 + x * width / 2000;
            int cy = height / 2 + y * height / 2000;
            FrameLayout.LayoutParams params = (FrameLayout.LayoutParams) box.getLayoutParams();
            params.leftMargin = Math.max(0, Math.min(width - boxWidth, cx - boxWidth / 2));
            params.topMargin = Math.max(0, Math.min(height - boxHeight, cy - boxHeight / 2));
            box.setLayoutParams(params);
            hint.setText("对焦点  X " + x + "  Y " + y
                    + "\n方向键移动 · OK 确定 · 返回取消");
        }

        private void commit() {
            try {
                Class<?> type = Class.forName(
                        "com.sony.imaging.app.base.shooting.camera.FocusAreaController");
                Object controller = type.getMethod("getInstance").invoke(null);
                try {
                    type.getMethod("setFocusPointIgnoreInhibit", int.class, int.class)
                            .invoke(controller, x, y);
                } catch (NoSuchMethodException ignored) {
                    type.getMethod("setFocusPoint", int.class, int.class)
                            .invoke(controller, x, y);
                }
                try {
                    type.getMethod("setValue", String.class).invoke(controller, "flex-spot");
                } catch (Throwable ignored) {}
            } catch (Throwable failure) {
                if (hint != null) hint.setText("对焦点写入失败: " + failure + "\n返回关闭");
            }
        }

        private int readCoordinate(String key) {
            try {
                Class<?> type = Class.forName(
                        "com.sony.imaging.app.base.shooting.camera.CameraSetting");
                Object setting = type.getMethod("getInstance").invoke(null);
                Object pair = type.getMethod("getParameters").invoke(setting);
                Object parameters = pair.getClass().getField("first").get(pair);
                String value = (String) parameters.getClass()
                        .getMethod("get", String.class).invoke(parameters, key);
                return value == null ? 0 : Integer.parseInt(value.trim());
            } catch (Throwable ignored) {
                return 0;
            }
        }
    }
}
