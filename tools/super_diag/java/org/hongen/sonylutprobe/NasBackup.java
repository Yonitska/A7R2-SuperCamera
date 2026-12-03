package org.hongen.sonylutprobe;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Environment;

import org.json.JSONObject;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.security.SecureRandom;
import java.security.cert.X509Certificate;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSession;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;

/**
 * Direct camera-to-NAS backup over the ASUSTOR ADM Web API.
 *
 * The camera only needs an IPv4 route to the NAS; no phone relay and no IPv6.
 * Configuration lives on the SD card so the camera's key-only UI never needs a
 * text keyboard: SONYLUT/nas.conf with host/port/account/password/path.
 */
public final class NasBackup {
    private static final String CONFIG_DIR = "SONYLUT";
    private static final String CONFIG_FILE = "nas.conf";
    private static final String PREF = "nas_backup";
    private static final String PREF_DONE = "uploaded";
    private static final String BOUNDARY = "----SonyA7R2NAS7f3a1c";
    private static volatile boolean running;
    private static volatile String status = "未启动";
    private static volatile Thread worker;
    private static volatile Activity activity;
    private static volatile boolean uploadAll;

    private NasBackup() {}

    public static synchronized void toggle(Activity current) {
        if (running) {
            stop(current);
        } else {
            start(current, false);
        }
    }

    public static synchronized void syncAll(Activity current) {
        if (running) {
            SuperLog.toast(current, "NAS 备份正在运行，请先停止");
            return;
        }
        start(current, true);
    }

    public static void start(Activity current, boolean all) {
        activity = current;
        Config config = Config.load();
        if (config.host.length() == 0 || config.account.length() == 0) {
            SuperLog.toast(current, "请先在 SD 卡 " + CONFIG_DIR + "/" + CONFIG_FILE
                    + " 填写 NAS 地址/账号/密码");
            SuperLog.log("nas config missing");
            return;
        }
        if (running) return;
        running = true;
        uploadAll = all;
        status = "正在连接 NAS …";
        SuperLog.log("nas start " + config.host + ":" + config.port + " path=" + config.path
                + (all ? " all" : ""));
        SuperLog.toast(current, "NAS 备份已开启" + (all ? "（全量）" : ""));
        Thread thread = new Thread(new Runnable() {
            public void run() { loop(); }
        }, "nas-backup");
        worker = thread;
        thread.setDaemon(true);
        thread.start();
    }

    public static synchronized void stop(Activity current) {
        running = false;
        Thread thread = worker;
        worker = null;
        if (thread != null) thread.interrupt();
        status = "已停止";
        SuperLog.log("nas stop");
        SuperLog.toast(current, "NAS 备份已停止");
    }

    private static void loop() {
        Config config = Config.load();
        try {
            String sid = login(config);
            if (sid == null) {
                status = "登录失败";
                SuperLog.toast(activity, "NAS 登录失败，请检查配置");
                return;
            }
            status = "已连接 NAS";
            SuperLog.log("nas login ok");
            setUploadedContext(activity);
            if (uploadAll) {
                uploadSnapshot(config, sid, true);
                uploadAll = false;
                status = "全量同步完成";
                SuperLog.toast(activity, "NAS 全量同步完成");
                return;
            }
            while (running) {
                boolean did = uploadSnapshot(config, sid, false);
                sleep(did ? 3000L : 8000L);
            }
        } catch (Throwable failure) {
            status = "错误: " + failure;
            SuperLog.log("nas loop fail " + failure);
        } finally {
            running = false;
            worker = null;
        }
    }

    private static boolean uploadSnapshot(Config config, String sid, boolean all) {
        boolean did = false;
        for (File file : scan()) {
            if (!running) break;
            String key = key(file);
            if (!all && uploaded().contains(key)) continue;
            did = true;
            status = "上传 " + file.getName();
            SuperLog.log("nas upload " + file.getName() + " " + file.length());
            try {
                upload(config, sid, file, all || config.overwrite);
                markUploaded(key);
                SuperLog.log("nas done " + file.getName());
            } catch (IOException failure) {
                SuperLog.log("nas upload fail " + file.getName() + ": " + failure);
            }
        }
        return did;
    }

    private static String login(Config config) throws Exception {
        String body = "act=login&account=" + enc(config.account.toLowerCase(Locale.US))
                + "&password=" + enc(config.password) + "&two-step-auth=true&stay=yes";
        JSONObject json = requestJson(config, "portal/apis/login.cgi", body, null, 20000);
        if (json == null || !json.optBoolean("success", false)) {
            SuperLog.log("nas login response " + (json == null ? "null" : json.toString()));
            return null;
        }
        return json.optString("sid", null);
    }

    private static boolean upload(Config config, String sid, File file, boolean overwrite)
            throws IOException {
        String name = file.getName();
        String path = config.path;
        String query = "act=upload&sid=" + enc(sid) + "&path=" + enc(path)
                + "&overwrite=" + (overwrite || config.overwrite ? "1" : "0")
                + "&mtime=" + (file.lastModified() / 1000L);
        String prefix = "--" + BOUNDARY + "\r\n"
                + "Content-Disposition: form-data; name=\"" + name + "\"; filename=\""
                + name + "\"\r\n"
                + "Content-Type: application/octet-stream\r\n\r\n";
        String suffix = "\r\n--" + BOUNDARY + "--\r\n";
        long total = prefix.getBytes("UTF-8").length + file.length()
                + suffix.getBytes("UTF-8").length;
        HttpURLConnection connection = open(config,
                "portal/apis/fileExplorer/upload.cgi?" + query);
        connection.setRequestMethod("POST");
        connection.setDoOutput(true);
        connection.setRequestProperty("Content-Type", "multipart/form-data; boundary=" + BOUNDARY);
        connection.setFixedLengthStreamingMode((int) total);
        connection.setConnectTimeout(15000);
        connection.setReadTimeout(600000);
        OutputStream out = connection.getOutputStream();
        try {
            out.write(prefix.getBytes("UTF-8"));
            FileInputStream input = new FileInputStream(file);
            try {
                byte[] buffer = new byte[128 * 1024];
                int read;
                while ((read = input.read(buffer)) >= 0) {
                    if (read == 0) continue;
                    out.write(buffer, 0, read);
                }
            } finally {
                input.close();
            }
            out.write(suffix.getBytes("UTF-8"));
            out.flush();
        } finally {
            out.close();
        }
        int code = connection.getResponseCode();
        String body = readText(code >= 400 ? connection.getErrorStream()
                : connection.getInputStream(), 1024 * 1024);
        connection.disconnect();
        if (code == 401 || code == 403) throw new IOException("401 " + body);
        if (code != 200) throw new IOException("HTTP " + code + " " + body);
        try {
            JSONObject json = new JSONObject(body);
            if (!json.optBoolean("success", false)) {
                throw new IOException("NAS " + json.optInt("error_code", -1) + " "
                        + json.optString("error_msg", ""));
            }
            return true;
        } catch (IOException rethrow) {
            throw rethrow;
        } catch (Throwable failure) {
            throw new IOException("bad NAS response: " + body, failure);
        }
    }

    private static JSONObject requestJson(Config config, String path, String form,
                                          String sid, int timeout) throws Exception {
        HttpURLConnection connection = open(config, path + (sid == null ? "" : "&sid=" + enc(sid)));
        connection.setRequestMethod("POST");
        connection.setDoOutput(true);
        connection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
        connection.setConnectTimeout(15000);
        connection.setReadTimeout(timeout);
        byte[] data = form.getBytes("UTF-8");
        connection.setFixedLengthStreamingMode(data.length);
        OutputStream out = connection.getOutputStream();
        try {
            out.write(data);
        } finally {
            out.close();
        }
        int code = connection.getResponseCode();
        String body = readText(code >= 400 ? connection.getErrorStream()
                : connection.getInputStream(), 1024 * 1024);
        connection.disconnect();
        if (body.length() == 0) return null;
        return new JSONObject(body);
    }

    private static HttpURLConnection open(Config config, String path) throws IOException {
        String scheme = config.https ? "https://" : "http://";
        URL url = new URL(scheme + config.host + ":" + config.port + "/" + path);
        HttpURLConnection connection = (HttpURLConnection) url.openConnection();
        connection.setUseCaches(false);
        connection.setRequestProperty("User-Agent", "Asustor AiData/Android A7R2");
        connection.setRequestProperty("Connection", "close");
        if (config.https && connection instanceof HttpsURLConnection) {
            HttpsURLConnection https = (HttpsURLConnection) connection;
            try {
                SSLContext context = SSLContext.getInstance("TLS");
                context.init(null, new TrustManager[]{new TrustAll()}, new SecureRandom());
                https.setSSLSocketFactory(context.getSocketFactory());
                https.setHostnameVerifier(new HostnameVerifier() {
                    public boolean verify(String hostname, SSLSession session) { return true; }
                });
            } catch (Throwable ignored) {}
        }
        return connection;
    }

    private static final class TrustAll implements X509TrustManager {
        public void checkClientTrusted(X509Certificate[] chain, String authType) {}
        public void checkServerTrusted(X509Certificate[] chain, String authType) {}
        public X509Certificate[] getAcceptedIssuers() { return new X509Certificate[0]; }
    }

    private static String readText(InputStream input, int limit) throws IOException {
        if (input == null) return "";
        java.io.ByteArrayOutputStream out = new java.io.ByteArrayOutputStream();
        byte[] buffer = new byte[4096];
        int read, total = 0;
        try {
            while ((read = input.read(buffer)) >= 0) {
                total += read;
                if (total > limit) break;
                out.write(buffer, 0, read);
            }
        } finally {
            input.close();
        }
        return out.toString("UTF-8");
    }

    private static String enc(String value) {
        try {
            return URLEncoder.encode(value == null ? "" : value, "UTF-8");
        } catch (Throwable ignored) {
            return "";
        }
    }

    private static List<File> scan() {
        List<File> out = new ArrayList<File>();
        File sd = Environment.getExternalStorageDirectory();
        if (sd == null) return out;
        walk(new File(sd, "DCIM"), 0, out);
        walk(new File(sd, "MP_ROOT"), 0, out);
        walk(new File(sd, "PRIVATE"), 0, out);
        Collections.sort(out, new Comparator<File>() {
            public int compare(File a, File b) {
                long x = a.lastModified(), y = b.lastModified();
                return x < y ? -1 : (x > y ? 1 : 0);
            }
        });
        return out;
    }

    private static void walk(File file, int depth, List<File> out) {
        if (file == null || depth > 6) return;
        File[] children;
        try { children = file.listFiles(); } catch (Throwable ignored) { return; }
        if (children == null) return;
        for (File child : children) {
            String name = child.getName();
            if (name.startsWith(".")) continue;
            if (child.isDirectory()) { walk(child, depth + 1, out); continue; }
            String lower = name.toLowerCase(Locale.US);
            boolean media = lower.endsWith(".jpg") || lower.endsWith(".jpeg")
                    || lower.endsWith(".mp4") || lower.endsWith(".mts")
                    || lower.endsWith(".m2ts");
            if (!media) continue;
            long length;
            try { length = child.length(); } catch (Throwable ignored) { continue; }
            if (length <= 0 || System.currentTimeMillis() - child.lastModified() < 3000L) continue;
            out.add(child);
        }
    }

    private static String key(File file) {
        return file.getName() + "|" + file.length() + "|" + file.lastModified();
    }

    private static SharedPreferences prefs() {
        Activity current = activity;
        if (current == null) return null;
        return current.getSharedPreferences(PREF, Context.MODE_PRIVATE);
    }

    private static Set<String> uploadedCache;

    private static void setUploadedContext(Activity current) {
        activity = current;
        uploadedCache = null;
    }

    private static Set<String> uploaded() {
        Set<String> cache = uploadedCache;
        if (cache != null) return cache;
        cache = new HashSet<String>();
        SharedPreferences preferences = prefs();
        if (preferences != null) {
            String text = preferences.getString(PREF_DONE, "");
            for (String line : text.split("\n")) {
                if (line.length() > 0) cache.add(line);
            }
        }
        uploadedCache = cache;
        return cache;
    }

    private static void markUploaded(String key) {
        Set<String> cache = uploaded();
        cache.add(key);
        SharedPreferences preferences = prefs();
        if (preferences == null) return;
        StringBuilder out = new StringBuilder();
        for (String line : cache) out.append(line).append('\n');
        preferences.edit().putString(PREF_DONE, out.toString()).commit();
    }

    public static String statusText() {
        Config config = Config.load();
        return "NAS: " + (config.host.length() == 0 ? "未配置" : config.host + ":" + config.port)
                + "\n目录: " + config.path
                + "\n状态: " + status;
    }

    public static String configText(Activity current) {
        Config config = Config.load();
        return "配置: " + config.file().getAbsolutePath()
                + "\n地址: " + (config.host.length() == 0 ? "-" : config.host + ":" + config.port)
                + "\n账号: " + config.account
                + "\n目录: " + config.path
                + "\nHTTPS: " + (config.https ? "是" : "否")
                + "\n覆盖: " + (config.overwrite ? "是" : "否");
    }

    public static void createTemplate(Activity current) {
        Config config = Config.load();
        if (config.exists) {
            SuperLog.toast(current, "配置文件已存在:\n" + config.file().getAbsolutePath());
            return;
        }
        try {
            File parent = config.file().getParentFile();
            if (parent != null && !parent.isDirectory()) parent.mkdirs();
            String text = "# A7R2 NAS backup\n"
                    + "host=192.168.1.10\n"
                    + "port=8000\n"
                    + "https=0\n"
                    + "account=admin\n"
                    + "password=CHANGE_ME\n"
                    + "path=/Photo/A7R2\n"
                    + "overwrite=0\n";
            FileOutputStream out = new FileOutputStream(config.file());
            try { out.write(text.getBytes("UTF-8")); } finally { out.close(); }
            SuperLog.toast(current, "已生成模板，请用电脑编辑:\n" + config.file().getAbsolutePath());
        } catch (Throwable failure) {
            SuperLog.toast(current, "生成配置失败: " + failure);
        }
    }

    public static void test(final Activity current) {
        if (current == null) return;
        new Thread(new Runnable() {
            public void run() {
                Config config = Config.load();
                if (config.host.length() == 0) {
                    SuperLog.toast(current, "未配置 NAS 地址");
                    return;
                }
                try {
                    String sid = login(config);
                    if (sid == null) {
                        SuperLog.toast(current, "NAS 登录失败");
                        return;
                    }
                    String body = requestText(config,
                            "portal/apis/fileExplorer/fileExplorer.cgi?act=file_list&sid="
                                    + enc(sid) + "&path=" + enc(config.path)
                                    + "&filter=&start=0&limit=10&onlydir=false");
                    SuperLog.log("nas test list " + body);
                    SuperLog.toast(current, "NAS 连接成功，目录可访问");
                } catch (Throwable failure) {
                    SuperLog.log("nas test fail " + failure);
                    SuperLog.toast(current, "NAS 测试失败: " + failure);
                }
            }
        }, "nas-test").start();
    }

    private static String requestText(Config config, String path) throws Exception {
        HttpURLConnection connection = open(config, path);
        int code = connection.getResponseCode();
        String body = readText(code >= 400 ? connection.getErrorStream()
                : connection.getInputStream(), 1024 * 1024);
        connection.disconnect();
        return code + " " + body;
    }

    private static void sleep(long millis) {
        try { Thread.sleep(millis); } catch (InterruptedException ignored) {}
    }

    private static final class Config {
        final String host;
        final int port;
        final boolean https;
        final String account;
        final String password;
        final String path;
        final boolean overwrite;
        final boolean exists;

        private Config(String host, int port, boolean https, String account,
                       String password, String path, boolean overwrite, boolean exists) {
            this.host = host;
            this.port = port;
            this.https = https;
            this.account = account;
            this.password = password;
            this.path = path.length() == 0 ? "/" : path;
            this.overwrite = overwrite;
            this.exists = exists;
        }

        File file() {
            return new File(new File(Environment.getExternalStorageDirectory(), CONFIG_DIR),
                    CONFIG_FILE);
        }

        static Config load() {
            File file = new File(new File(Environment.getExternalStorageDirectory(), CONFIG_DIR),
                    CONFIG_FILE);
            String host = "", account = "", password = "", path = "/";
            int port = 8000;
            boolean https = false, overwrite = false, exists = file.isFile();
            if (exists) {
                try {
                    FileInputStream input = new FileInputStream(file);
                    java.io.ByteArrayOutputStream out = new java.io.ByteArrayOutputStream();
                    byte[] buffer = new byte[4096];
                    int read;
                    while ((read = input.read(buffer)) >= 0) out.write(buffer, 0, read);
                    input.close();
                    for (String line : out.toString("UTF-8").split("\n")) {
                        line = line.trim();
                        if (line.length() == 0 || line.startsWith("#")) continue;
                        int eq = line.indexOf('=');
                        if (eq <= 0) continue;
                        String key = line.substring(0, eq).trim().toLowerCase(Locale.US);
                        String value = line.substring(eq + 1).trim();
                        if (key.equals("host")) host = value;
                        else if (key.equals("port")) port = Integer.parseInt(value);
                        else if (key.equals("https")) https = value.equals("1")
                                || value.equalsIgnoreCase("true");
                        else if (key.equals("account")) account = value;
                        else if (key.equals("password")) password = value;
                        else if (key.equals("path")) path = value;
                        else if (key.equals("overwrite")) overwrite = value.equals("1")
                                || value.equalsIgnoreCase("true");
                    }
                } catch (Throwable failure) {
                    SuperLog.log("nas config fail " + failure);
                }
            }
            return new Config(host, port, https, account, password, path, overwrite, exists);
        }
    }
}
