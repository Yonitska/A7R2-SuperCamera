package org.hongen.sonylutprobe;

import android.app.Activity;
import android.content.Context;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.view.KeyEvent;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/** Actions attached to the native Page rows. No custom list UI: every action
 * is a normal MENU item, and results are shown as Toasts or in the log file. */
public final class SuperMenuActions {
    private static volatile boolean autoTransfer;

    private SuperMenuActions() {}

    public static boolean isMenu(String id) {
        return id != null && (id.startsWith("SuperTransferMenu_")
                || id.startsWith("SuperDebugMenu_")
                || id.startsWith("SuperNasMenu_")
                || "SuperFocusMenu".equals(id));
    }

    public static String label(String id) {
        if (id == null) return null;
        if ("SuperFocusMenu".equals(id)) return "对焦点选择";
        if ("SuperTransferMenu_Open".equals(id)) return "打开/关闭手机传输";
        if ("SuperTransferMenu_Status".equals(id)) return "传输状态";
        if ("SuperTransferMenu_Hotspot".equals(id)) return "热点信息";
        if ("SuperTransferMenu_Auto".equals(id)) return "边拍边传";
        if ("SuperTransferMenu_Sync".equals(id)) return "一键同步";
        if ("SuperDebugMenu_Log".equals(id)) return "运行日志";
        if ("SuperDebugMenu_Network".equals(id)) return "网络状态";
        if ("SuperDebugMenu_Wifi".equals(id)) return "Wi-Fi 开/关";
        if ("SuperDebugMenu_Adb".equals(id)) return "ADB 开/关";
        if ("SuperDebugMenu_Telnet".equals(id)) return "Telnet 开/关";
        if ("SuperDebugMenu_Export".equals(id)) return "导出日志";
        if ("SuperDebugMenu_Clear".equals(id)) return "清空日志";
        if ("SuperNasMenu_Status".equals(id)) return "NAS 状态";
        if ("SuperNasMenu_Start".equals(id)) return "开始/停止 NAS 备份";
        if ("SuperNasMenu_SyncAll".equals(id)) return "立即同步全部";
        if ("SuperNasMenu_Test".equals(id)) return "测试 NAS 连接";
        if ("SuperNasMenu_Config".equals(id)) return "NAS 配置";
        if ("SuperNasMenu_Template".equals(id)) return "生成配置模板";
        return null;
    }

    public static boolean handleKey(Activity activity, KeyEvent event) {
        if (event != null && event.getAction() == KeyEvent.ACTION_DOWN
                && event.getRepeatCount() == 0) {
            SuperLog.key(event.getScanCode(), event.getAction());
        }
        if (event != null && event.getScanCode() == 520
                && SuperApscIndicator.isMovieMode()) {
            if (event.getAction() == KeyEvent.ACTION_DOWN
                    && event.getRepeatCount() == 0) {
                toggleApsc(activity);
            }
            return true;
        }
        SuperApscIndicator.onKey(activity, event);
        if (event != null && event.getAction() == KeyEvent.ACTION_DOWN
                && event.getRepeatCount() == 0 && event.getScanCode() == 623) {
            showFocus(activity);
            return true;
        }
        return false;
    }

    private static void toggleApsc(Activity activity) {
        SuperApscIndicator.expectToggle(activity);
        try {
            Class.forName("org.hongen.sonylutprobe.SuperApsc")
                    .getMethod("toggleFromMenu").invoke(null);
            SuperLog.log("apsc fn toggle");
        } catch (Throwable failure) {
            SuperLog.log("apsc fn fail " + failure);
        }
        SuperApscIndicator.refreshSoon(activity);
    }

    public static void handle(String id) {
        Activity activity = activity();
        if ("SuperFocusMenu".equals(id)) {
            showFocus(activity);
        } else if ("SuperTransferMenu_Open".equals(id)) {
            toggleTransfer(activity);
        } else if ("SuperTransferMenu_Status".equals(id)) {
            SuperLog.toast(activity, transferText());
        } else if ("SuperTransferMenu_Hotspot".equals(id)) {
            SuperLog.toast(activity, networkText(activity));
        } else if ("SuperTransferMenu_Auto".equals(id)) {
            toggleAuto(activity);
        } else if ("SuperTransferMenu_Sync".equals(id)) {
            refresh(activity);
        } else if ("SuperDebugMenu_Log".equals(id)) {
            SuperLog.toast(activity, "最近日志:\n" + tail(5));
        } else if ("SuperDebugMenu_Network".equals(id)) {
            SuperLog.toast(activity, networkText(activity) + "\n" + transferText());
        } else if ("SuperDebugMenu_Wifi".equals(id)) {
            toggleWifi(activity);
        } else if ("SuperDebugMenu_Adb".equals(id)) {
            toggleDaemon(activity, "setAdb", "adbRunning", "ADB");
        } else if ("SuperDebugMenu_Telnet".equals(id)) {
            toggleDaemon(activity, "setTelnet", "telnetRunning", "Telnet");
        } else if ("SuperDebugMenu_Export".equals(id)) {
            SuperLog.export(activity);
        } else if ("SuperDebugMenu_Clear".equals(id)) {
            SuperLog.clear();
            SuperLog.toast(activity, "日志已清空");
        } else if ("SuperNasMenu_Status".equals(id)) {
            SuperLog.toast(activity, NasBackup.statusText());
        } else if ("SuperNasMenu_Start".equals(id)) {
            NasBackup.toggle(activity);
        } else if ("SuperNasMenu_SyncAll".equals(id)) {
            NasBackup.syncAll(activity);
        } else if ("SuperNasMenu_Test".equals(id)) {
            NasBackup.test(activity);
        } else if ("SuperNasMenu_Config".equals(id)) {
            SuperLog.toast(activity, NasBackup.configText(activity));
        } else if ("SuperNasMenu_Template".equals(id)) {
            NasBackup.createTemplate(activity);
        }
    }

    private static Activity activity() {
        try {
            Class<?> type = Class.forName("org.hongen.sonylutprobe.SuperActivity");
            return (Activity) type.getMethod("get").invoke(null);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static void showFocus(Activity activity) {
        if (activity == null) return;
        try {
            Class.forName("org.hongen.sonylutprobe.SuperFocusPoint")
                    .getMethod("show", Activity.class).invoke(null, activity);
        } catch (Throwable failure) {
            SuperLog.log("focus show fail " + failure);
            SuperLog.toast(activity, "对焦点界面打开失败: " + failure);
        }
    }

    private static boolean transferRunning() {
        try {
            Field field = Class.forName("org.hongen.sonylutprobe.SuperTransfer")
                    .getDeclaredField("running");
            field.setAccessible(true);
            return field.getBoolean(null);
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static void toggleTransfer(Activity activity) {
        if (activity == null) return;
        try {
            Class<?> type = Class.forName("org.hongen.sonylutprobe.SuperTransfer");
            boolean was = transferRunning();
            if (was) type.getMethod("stop", Activity.class).invoke(null, activity);
            else type.getMethod("start", Activity.class).invoke(null, activity);
            SuperLog.log("transfer menu " + (was ? "stop" : "start"));
        } catch (Throwable failure) {
            SuperLog.log("transfer toggle fail " + failure);
            SuperLog.toast(activity, "手机传输切换失败: " + failure);
        }
    }

    private static void toggleAuto(Activity activity) {
        autoTransfer = !autoTransfer;
        if (autoTransfer && !transferRunning() && activity != null) {
            try {
                Class.forName("org.hongen.sonylutprobe.SuperTransfer")
                        .getMethod("start", Activity.class).invoke(null, activity);
            } catch (Throwable failure) {
                SuperLog.log("auto start fail " + failure);
            }
        }
        SuperLog.log("auto transfer " + (autoTransfer ? "on" : "off"));
        SuperLog.toast(activity, autoTransfer
                ? "边拍边传已开启：传输服务保持运行"
                : "边拍边传已关闭（服务可继续运行）");
    }

    private static void refresh(Activity activity) {
        try {
            Class<?> type = Class.forName("org.hongen.sonylutprobe.SuperTransfer");
            Field cache = type.getDeclaredField("cache");
            cache.setAccessible(true);
            cache.set(null, null);
            Field cacheAt = type.getDeclaredField("cacheAt");
            cacheAt.setAccessible(true);
            cacheAt.setLong(null, 0L);
            SuperLog.log("transfer manifest refreshed");
            SuperLog.toast(activity, "已刷新清单，请在手机 App 点击同步");
        } catch (Throwable failure) {
            SuperLog.log("refresh fail " + failure);
            SuperLog.toast(activity, "刷新失败: " + failure);
        }
    }

    private static String transferText() {
        try {
            Class<?> type = Class.forName("org.hongen.sonylutprobe.SuperTransfer");
            Field running = type.getDeclaredField("running");
            running.setAccessible(true);
            Field ip = type.getDeclaredField("localIp");
            ip.setAccessible(true);
            Field port = type.getDeclaredField("httpPort");
            port.setAccessible(true);
            Object address = ip.get(null);
            return "传输服务: " + (running.getBoolean(null) ? "运行中" : "已停止")
                    + "\nIP: " + (address == null ? "-" : address)
                    + "  端口: " + port.getInt(null);
        } catch (Throwable failure) {
            return "传输状态读取失败: " + failure;
        }
    }

    private static String networkText(Activity activity) {
        try {
            WifiManager manager = (WifiManager) activity.getSystemService(Context.WIFI_SERVICE);
            WifiInfo info = manager == null ? null : manager.getConnectionInfo();
            String ssid = info == null ? "?" : info.getSSID();
            int raw = info == null ? 0 : info.getIpAddress();
            return "Wi-Fi: " + ssid + "\n本机 IP: " + (raw & 255) + "."
                    + ((raw >> 8) & 255) + "." + ((raw >> 16) & 255) + "."
                    + ((raw >> 24) & 255);
        } catch (Throwable failure) {
            return "Wi-Fi 读取失败: " + failure;
        }
    }

    private static String tail(int lines) {
        String[] all = SuperLog.text().split("\n");
        int start = Math.max(0, all.length - lines);
        StringBuilder out = new StringBuilder();
        for (int i = start; i < all.length; i++) {
            if (all[i].length() > 0) out.append(all[i]).append('\n');
        }
        return out.toString();
    }

    private static Object tweakTools(Activity activity) throws Exception {
        Class<?> type = Class.forName("org.hongen.sonylutprobe.TweakTools");
        Constructor<?> constructor = type.getDeclaredConstructor(Context.class);
        constructor.setAccessible(true);
        return constructor.newInstance(activity);
    }

    private static Object tweakStatus(Object tools) throws Exception {
        Method method = tools.getClass().getDeclaredMethod("readStatus");
        method.setAccessible(true);
        return method.invoke(tools);
    }

    private static boolean statusBool(Object status, String name) throws Exception {
        Field field = status.getClass().getDeclaredField(name);
        field.setAccessible(true);
        return field.getBoolean(status);
    }

    private static void toggleWifi(final Activity activity) {
        if (activity == null) return;
        new Thread(new Runnable() {
            public void run() {
                try {
                    Object tools = tweakTools(activity);
                    Object status = tweakStatus(tools);
                    boolean enabled = statusBool(status, "wifiEnabled");
                    Method method = tools.getClass()
                            .getDeclaredMethod("setWifiAndWait", boolean.class, long.class);
                    method.setAccessible(true);
                    boolean ok = ((Boolean) method.invoke(tools, Boolean.valueOf(!enabled),
                            Long.valueOf(8000L))).booleanValue();
                    SuperLog.log("wifi toggle " + (enabled ? "off" : "on") + " ok=" + ok);
                    SuperLog.toast(activity, ok ? (enabled ? "Wi-Fi 已关闭" : "Wi-Fi 已开启")
                            : "Wi-Fi 切换失败");
                } catch (Throwable failure) {
                    SuperLog.log("wifi fail " + failure);
                    SuperLog.toast(activity, "Wi-Fi 切换失败: " + failure);
                }
            }
        }, "super-wifi").start();
    }

    private static void toggleDaemon(final Activity activity, final String setter,
                                     final String statusField, final String name) {
        if (activity == null) return;
        new Thread(new Runnable() {
            public void run() {
                try {
                    Object tools = tweakTools(activity);
                    Object status = tweakStatus(tools);
                    boolean running = statusBool(status, statusField);
                    Method method = tools.getClass().getDeclaredMethod(setter, boolean.class);
                    method.setAccessible(true);
                    method.invoke(tools, Boolean.valueOf(!running));
                    SuperLog.log(name + " toggle -> " + (!running));
                    SuperLog.toast(activity, running ? (name + " 已停止") : (name + " 已启动"));
                } catch (Throwable failure) {
                    SuperLog.log(name + " fail " + failure);
                    SuperLog.toast(activity, name + " 切换失败: " + failure);
                }
            }
        }, "super-daemon").start();
    }
}
