package org.hongen.sonylutprobe;

import android.app.Activity;
import android.content.Context;
import android.graphics.Color;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Handler;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.lang.reflect.Field;

/** Full-screen, read-only diagnostics. It refreshes once a second and shows
 * the newest entries; MENU/BACK closes it. No camera parameters are touched. */
public final class SuperInfoOverlay {
    private static final int MODE_LOG = 0;
    private static final int MODE_TRANSFER = 1;
    private static final int MODE_NETWORK = 2;
    private static SuperInfoOverlay current;

    private final Activity activity;
    private final int mode;
    private final Handler handler = new Handler();
    private final Runnable ticker = new Runnable() {
        public void run() {
            render();
            handler.postDelayed(this, 1000L);
        }
    };
    private FrameLayout root;
    private TextView text;

    private SuperInfoOverlay(Activity activity, int mode) {
        this.activity = activity;
        this.mode = mode;
    }

    public static void showLog(Activity activity) { show(activity, MODE_LOG); }
    public static void showTransfer(Activity activity) { show(activity, MODE_TRANSFER); }
    public static void showNetwork(Activity activity) { show(activity, MODE_NETWORK); }

    private static void show(Activity activity, int mode) {
        if (current != null) current.close();
        if (activity == null) return;
        current = new SuperInfoOverlay(activity, mode);
        current.open();
    }

    public static boolean handleKey(KeyEvent event) {
        SuperInfoOverlay panel = current;
        return panel != null && panel.handle(event);
    }

    private void open() {
        root = new FrameLayout(activity);
        root.setBackgroundColor(0xD9000000);
        text = new TextView(activity);
        text.setTextColor(Color.WHITE);
        text.setTextSize(18);
        text.setGravity(Gravity.TOP | Gravity.LEFT);
        text.setPadding(40, 24, 40, 24);
        root.addView(text, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        activity.addContentView(root, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        render();
        handler.postDelayed(ticker, 1000L);
    }

    private void close() {
        handler.removeCallbacksAndMessages(null);
        try {
            if (root != null && root.getParent() instanceof ViewGroup)
                ((ViewGroup) root.getParent()).removeView(root);
        } catch (Throwable ignored) {}
        root = null;
        text = null;
        current = null;
    }

    private boolean handle(KeyEvent event) {
        if (event == null) return true;
        if (event.getAction() != KeyEvent.ACTION_DOWN) return true;
        int code = event.getKeyCode();
        int scan = event.getScanCode();
        if (code == KeyEvent.KEYCODE_BACK || code == KeyEvent.KEYCODE_MENU
                || scan == 514 || scan == 0x202) {
            close();
        }
        return true;
    }

    private void render() {
        if (text == null) return;
        String title;
        String body;
        if (mode == MODE_LOG) {
            title = "运行日志";
            body = tail(SuperLog.text(), 18);
        } else if (mode == MODE_TRANSFER) {
            title = "手机传输状态";
            body = transferStatus() + "\n\n最近日志:\n" + tail(SuperLog.text(), 10);
        } else {
            title = "网络与传输";
            body = networkStatus() + "\n\n" + transferStatus()
                    + "\n热点由相机原生 Wi-Fi 设置决定；手机需连接同一热点。";
        }
        text.setText(title + "  (MENU/返回关闭)\n\n" + body);
    }

    private String tail(String text, int lines) {
        if (text == null) return "";
        String[] all = text.split("\n");
        int start = Math.max(0, all.length - lines);
        StringBuilder out = new StringBuilder();
        for (int i = start; i < all.length; i++) {
            if (all[i].length() == 0) continue;
            out.append(all[i]).append('\n');
        }
        return out.toString();
    }

    private String transferStatus() {
        boolean running = boolField("org.hongen.sonylutprobe.SuperTransfer", "running");
        String ip = stringField("org.hongen.sonylutprobe.SuperTransfer", "localIp");
        int port = intField("org.hongen.sonylutprobe.SuperTransfer", "httpPort");
        return "服务: " + (running ? "运行中" : "已停止")
                + "\n相机 IP: " + (ip == null ? "-" : ip)
                + "\n端口: " + port;
    }

    private String networkStatus() {
        try {
            WifiManager manager = (WifiManager) activity.getSystemService(Context.WIFI_SERVICE);
            WifiInfo info = manager == null ? null : manager.getConnectionInfo();
            String ssid = info == null ? "?" : info.getSSID();
            int raw = info == null ? 0 : info.getIpAddress();
            String ip = (raw & 255) + "." + ((raw >> 8) & 255) + "."
                    + ((raw >> 16) & 255) + "." + ((raw >> 24) & 255);
            return "Wi-Fi: " + ssid + "\n本机 IP: " + ip;
        } catch (Throwable failure) {
            return "Wi-Fi: 读取失败 " + failure;
        }
    }

    private static Object staticField(String className, String name) {
        try {
            Class<?> type = Class.forName(className);
            Field field = type.getDeclaredField(name);
            field.setAccessible(true);
            return field.get(null);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static boolean boolField(String className, String name) {
        Object value = staticField(className, name);
        return value instanceof Boolean && ((Boolean) value).booleanValue();
    }

    private static int intField(String className, String name) {
        Object value = staticField(className, name);
        return value instanceof Number ? ((Number) value).intValue() : 0;
    }

    private static String stringField(String className, String name) {
        Object value = staticField(className, name);
        return value == null ? null : String.valueOf(value);
    }
}
