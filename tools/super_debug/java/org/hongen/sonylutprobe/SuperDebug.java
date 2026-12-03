package org.hongen.sonylutprobe;

import android.app.Activity;
import android.graphics.Color;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;

/**
 * Minimal on-camera debug panel. C1 opens it; arrows select; OK toggles;
 * C1/MENU/BACK closes. The panel is an overlay, so the native preview and
 * camera key routing stay in place.
 *
 * TweakTools and the com.github.ma1co.openmemories.tweak classes are the MIT
 * OpenMemories Tweak v0.11 port; the ADB binary is AOSP adbd (Apache-2.0).
 */
public final class SuperDebug {
    private static volatile Overlay overlay;
    private static volatile Activity current;

    private SuperDebug() {}

    public static boolean handleKey(Activity activity, KeyEvent event) {
        if (event == null) return false;
        current = activity;
        // Do not write a file for every key: the camera's SD card is slow and
        // synchronous writes on the UI thread can stall the menu. The crash
        // handler and the chooser lifecycle logs are enough to locate faults.
        // The stable flat-menu build does not expose LUT selection. Do not
        // resume the post-capture LUT watcher here: a stale LUT preference from
        // an earlier build would otherwise start the native engine on the first
        // key press.
        if (SuperNativeModes.handleKey(activity, event)) return true;
        if (SuperFocusPoint.handleKey(activity, event)) return true;
        if (SuperFilmPicker.handleKey(activity, event)) return true;
        Overlay panel = overlay;
        if (panel != null) return panel.handle(event);
        if (SuperFocusPoint.handleDown(activity, event)) return true;
        if (SuperApsc.handleLeft(activity, event)) return true;
        return false;
    }

    /** Called by the native menu item; C1 is left to the camera's WB role. */
    public static void show(Activity activity) {
        current = activity;
        if (overlay != null) { overlay.close(); return; }
        Overlay panel = new Overlay(activity);
        overlay = panel;
        panel.show();
    }

    public static void showAttached() {
        Activity activity = current;
        if (activity != null) show(activity);
    }

    static Activity currentActivity() { return current; }

    private static final class Overlay {
        private final Activity activity;
        private final TweakTools tools;
        private FrameLayout root;
        private TextView text;
        private TweakTools.Status status;
        private String error = "";
        private int selected = 0;
        private boolean busy;

        Overlay(Activity activity) {
            this.activity = activity;
            this.tools = new TweakTools(activity);
        }

        void show() {
            root = new FrameLayout(activity);
            root.setBackgroundColor(0xE6000000);
            text = new TextView(activity);
            text.setTextColor(Color.WHITE);
            text.setTextSize(22);
            text.setGravity(Gravity.TOP | Gravity.LEFT);
            text.setPadding(48, 32, 48, 32);
            root.addView(text, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            activity.addContentView(root, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            render();
            refresh();
        }

        void close() {
            try {
                if (root != null && root.getParent() instanceof ViewGroup)
                    ((ViewGroup) root.getParent()).removeView(root);
            } catch (Throwable ignored) {}
            root = null;
            text = null;
            overlay = null;
        }

        boolean handle(KeyEvent event) {
            if (event.getAction() != KeyEvent.ACTION_DOWN) return true;
            int scan = event.getScanCode();
            int code = event.getKeyCode();
            if (code == KeyEvent.KEYCODE_BACK || code == KeyEvent.KEYCODE_MENU
                    || scan == 514) {
                close();
                return true;
            }
            if (scan == 103 || code == KeyEvent.KEYCODE_DPAD_UP) {
                selected = (selected + 3) % 4;
                render();
                return true;
            }
            if (scan == 108 || code == KeyEvent.KEYCODE_DPAD_DOWN) {
                selected = (selected + 1) % 4;
                render();
                return true;
            }
            if (scan == 232 || code == KeyEvent.KEYCODE_DPAD_CENTER
                    || code == KeyEvent.KEYCODE_ENTER) {
                toggleSelected();
                return true;
            }
            return false;
        }

        private void toggleSelected() {
            if (busy) return;
            if (selected == 3) { close(); return; }
            busy = true;
            render();
            final int action = selected;
            Thread worker = new Thread(new Runnable() {
                public void run() {
                    try {
                        if (action == 0) {
                            boolean target = status != null && status.wifiEnabled;
                            tools.setWifiAndWait(!target, 8000);
                        } else if (action == 1) {
                            tools.setAdb(status == null || !status.adbRunning);
                        } else if (action == 2) {
                            tools.setTelnet(status == null || !status.telnetRunning);
                        }
                        error = "";
                    } catch (Throwable failure) {
                        error = "操作失败: " + failure;
                    }
                    busy = false;
                    refresh();
                }
            }, "super-debug");
            worker.setDaemon(true);
            worker.start();
        }

        private void refresh() {
            busy = true;
            postRender();
            Thread worker = new Thread(new Runnable() {
                public void run() {
                    final TweakTools.Status value;
                    try {
                        value = tools.readStatus();
                    } catch (Throwable failure) {
                        error = "读取失败: " + failure;
                        busy = false;
                        postRender();
                        return;
                    }
                    activity.runOnUiThread(new Runnable() {
                        public void run() {
                            status = value;
                            busy = false;
                            render();
                        }
                    });
                }
            }, "super-debug-status");
            worker.setDaemon(true);
            worker.start();
        }

        private void postRender() {
            activity.runOnUiThread(new Runnable() {
                public void run() { render(); }
            });
        }

        private void render() {
            if (text == null) return;
            StringBuilder out = new StringBuilder();
            out.append("调试工具  (MENU/返回关闭)\n\n");
            if (status == null) {
                out.append("正在读取…\n");
            } else {
                out.append("机型: ").append(status.model).append('\n');
                out.append("区域: ").append(status.region).append('\n');
                out.append("序列号: ").append(status.serial).append('\n');
                out.append("Android: ").append(status.platform).append("\n\n");
                out.append("Wi-Fi: ").append(status.wifiDetail).append('\n');
                out.append("ADB: ").append(status.adbRunning ? "运行中 :5555" : "已停止").append('\n');
                out.append("Telnet: ").append(status.telnetRunning ? "运行中 :23" : "已停止").append('\n');
            }
            if (error.length() > 0) out.append('\n').append(error).append('\n');
            out.append('\n');
            String[] rows = {
                    "Wi-Fi " + (status != null && status.wifiEnabled ? "关闭" : "开启"),
                    "ADB " + (status != null && status.adbRunning ? "停止" : "启动"),
                    "Telnet " + (status != null && status.telnetRunning ? "停止" : "启动"),
                    "关闭"
            };
            for (int i = 0; i < rows.length; i++) {
                out.append(i == selected ? "▶ " : "   ").append(rows[i]).append('\n');
            }
            if (busy) out.append("\n处理中…\n");
            out.append("\n注意：ADB/Telnet 无密码，仅在同一 Wi-Fi 内使用。\n");
            text.setText(out.toString());
        }
    }
}
