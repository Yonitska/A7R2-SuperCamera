package org.hongen.sonylutprobe;

import android.app.Activity;
import android.graphics.Color;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;

/**
 * Native, real-time special modes.
 *
 * The PictureEffectPlus base does not expose a Picture Profile controller, but
 * it does expose the camera's DRO/Auto HDR controller and Scene Selection
 * controller. Those are applied by the camera before JPEG encoding, so there is
 * no second JPEG pass and no banding.
 *
 * Night: Hand-held Twilight / High Sensitivity use the camera's multi-frame
 * noise reduction. HDR: Backlight Correction HDR or Auto HDR. Portrait: Soft
 * Skin. DRO lifts shadows and rolls off highlights in-camera.
 */
public final class SuperNativeModes {
    private static volatile Overlay overlay;

    private SuperNativeModes() {}

    public static boolean handleKey(Activity activity, KeyEvent event) {
        Overlay panel = overlay;
        return panel != null && panel.handle(event);
    }

    public static void show(Activity activity) {
        if (overlay != null) { overlay.close(); return; }
        Overlay panel = new Overlay(activity);
        overlay = panel;
        panel.show();
    }

    public static void showAttached() {
        Activity activity = SuperDebug.currentActivity();
        if (activity != null) show(activity);
    }

    private static final class Mode {
        final String label, action;
        Mode(String label, String action) { this.label = label; this.action = action; }
    }

    private static final Mode[] MODES = {
            new Mode("关闭 / 恢复普通拍摄", "off"),
            new Mode("夜景 · 手持（多帧降噪）", "scene:hand_held_twilight"),
            new Mode("夜景 · 高感（多帧降噪）", "scene:high-sensitivity"),
            new Mode("夜景 · 黄昏（长曝光倾向）", "scene:twilight"),
            new Mode("HDR · 背光修正", "scene:back-light"),
            new Mode("HDR · 自动", "hdr:HdrAuto"),
            new Mode("DRO · 自动（暗部提亮）", "dro:DroAuto"),
            new Mode("DRO · Lv2", "dro:DroL2"),
            new Mode("DRO · Lv4", "dro:DroL4"),
            new Mode("人像 · 柔肤", "scene:soft-skin"),
            new Mode("通透 · DRO Lv3", "dro:DroL3"),
    };

    private static final class Overlay {
        private final Activity activity;
        private FrameLayout root;
        private TextView text;
        private int selected;
        private String status = "";
        private boolean busy;

        Overlay(Activity activity) { this.activity = activity; }

        void show() {
            root = new FrameLayout(activity);
            root.setBackgroundColor(0xA6000000);
            text = new TextView(activity);
            text.setTextColor(Color.WHITE);
            text.setTextSize(21);
            text.setGravity(Gravity.TOP | Gravity.LEFT);
            text.setPadding(44, 28, 44, 28);
            root.addView(text, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            activity.addContentView(root, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            render();
        }

        void close() {
            try {
                if (root != null && root.getParent() instanceof ViewGroup)
                    ((ViewGroup) root.getParent()).removeView(root);
            } catch (Throwable ignored) {}
            root = null; text = null; overlay = null;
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
            if (scan == 103 || code == KeyEvent.KEYCODE_DPAD_UP
                    || scan == 526 || scan == 529 || scan == 634) {
                selected = (selected + MODES.length - 1) % MODES.length;
                render();
                return true;
            }
            if (scan == 108 || code == KeyEvent.KEYCODE_DPAD_DOWN
                    || scan == 525 || scan == 528 || scan == 635) {
                selected = (selected + 1) % MODES.length;
                render();
                return true;
            }
            if (scan == 232 || code == KeyEvent.KEYCODE_DPAD_CENTER
                    || code == KeyEvent.KEYCODE_ENTER) {
                apply();
                return true;
            }
            return false;
        }

        private void apply() {
            if (busy) return;
            busy = true;
            status = "应用中…";
            render();
            final String action = MODES[selected].action;
            Thread worker = new Thread(new Runnable() {
                public void run() {
                    String result;
                    try {
                        result = applyNative(action);
                    } catch (Throwable failure) {
                        result = "失败: " + failure;
                    }
                    final String message = result;
                    activity.runOnUiThread(new Runnable() {
                        public void run() {
                            busy = false;
                            status = message;
                            render();
                        }
                    });
                }
            }, "native-mode");
            worker.setDaemon(true);
            worker.start();
        }

        private void render() {
            if (text == null) return;
            StringBuilder out = new StringBuilder();
            out.append("原生实时模式  (MENU/返回关闭)\n\n");
            out.append("这些模式由相机在 JPEG 编码前处理，不做二次压缩。\n\n");
            for (int i = 0; i < MODES.length; i++) {
                out.append(i == selected ? "▶ " : "   ").append(MODES[i].label).append('\n');
            }
            if (status.length() > 0) out.append('\n').append(status).append('\n');
            out.append("\n上下/转盘选择 · OK 应用 · MENU/返回关闭\n");
            text.setText(out.toString());
        }
    }

    private static String applyNative(String action) throws Exception {
        menuState(true);
        try {
            if (action.equals("off")) {
                setExposureMode("program-auto");
                droHdr("off");
                return "已恢复普通拍摄";
            }
            if (action.startsWith("scene:")) {
                String scene = action.substring(6);
                droHdr("off");
                setScene(scene);
                return "已应用场景: " + scene;
            }
            if (action.startsWith("hdr:")) {
                setExposureMode("program-auto");
                droHdr(action.substring(4));
                return "已应用 HDR: " + action.substring(4);
            }
            if (action.startsWith("dro:")) {
                setExposureMode("program-auto");
                droHdr(action.substring(4));
                return "已应用 DRO: " + action.substring(4);
            }
            return "未知模式";
        } finally {
            menuState(false);
        }
    }

    private static void setExposureMode(String mode) throws Exception {
        Class<?> type = Class.forName(
                "com.sony.imaging.app.base.shooting.camera.ExposureModeController");
        Object controller = type.getMethod("getInstance").invoke(null);
        type.getMethod("setValue", String.class, String.class)
                .invoke(controller, "ExposureMode", mode);
    }

    private static void setScene(String scene) throws Exception {
        Class<?> type = Class.forName(
                "com.sony.imaging.app.base.shooting.camera.ExposureModeController");
        Object controller = type.getMethod("getInstance").invoke(null);
        type.getMethod("setValue", String.class, String.class)
                .invoke(controller, "ExposureMode", "SceneSelectionMode");
        type.getMethod("setValue", String.class, String.class)
                .invoke(controller, "SceneSelectionMode", scene);
    }

    private static void droHdr(String mode) throws Exception {
        Class<?> type = Class.forName(
                "com.sony.imaging.app.base.shooting.camera.DROAutoHDRController");
        Object controller = type.getMethod("getInstance").invoke(null);
        type.getMethod("setValue", String.class, String.class)
                .invoke(controller, "DroHdr", mode);
    }

    private static void menuState(boolean enabled) {
        try {
            Class<?> type = Class.forName(
                    "com.yuki.imaging.app.pictureeffectplus.shooting.PictureEffectEEState");
            type.getMethod("setIsMenuStateAdd", boolean.class).invoke(null, enabled);
        } catch (Throwable ignored) {}
    }
}
