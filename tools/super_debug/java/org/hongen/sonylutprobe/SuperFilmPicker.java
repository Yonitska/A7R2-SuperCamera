package org.hongen.sonylutprobe;

import android.app.Activity;
import android.graphics.Color;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;

/**
 * Two-level, semi-transparent film chooser.
 *
 * The live view stays visible behind the panel. Category tabs are changed with
 * Left/Right; Up/Down or any dial moves through the filtered list. The
 * highlighted item is applied immediately so the preview changes while
 * browsing; OK closes, MENU/Back cancels.
 */
public final class SuperFilmPicker {
    private static volatile Overlay overlay;

    private SuperFilmPicker() {}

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

    private static final class Item {
        final String id, category, name;
        Item(String id, String category, String name) {
            this.id = id; this.category = category; this.name = name;
        }
    }

    private static final class Overlay {
        private final Activity activity;
        private final List<Item> items = new ArrayList<Item>();
        private final List<String> categories = new ArrayList<String>();
        private FrameLayout root;
        private TextView text;
        private int category;
        private int selected;
        private int top;
        private String error = "";
        private String applied = "";

        Overlay(Activity activity) { this.activity = activity; }

        void show() {
            load();
            setMenuState(true);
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
            selected = 0;
            top = 0;
            render();
        }

        void close() {
            try {
                if (root != null && root.getParent() instanceof ViewGroup)
                    ((ViewGroup) root.getParent()).removeView(root);
            } catch (Throwable ignored) {}
            setMenuState(false);
            root = null; text = null; overlay = null;
        }

        private void setMenuState(boolean on) {
            try {
                Class<?> type = Class.forName(
                        "com.yuki.imaging.app.pictureeffectplus.shooting.PictureEffectEEState");
                type.getMethod("setIsMenuStateAdd", boolean.class).invoke(null, on);
            } catch (Throwable ignored) {}
        }

        private void load() {
            try {
                BufferedReader reader = new BufferedReader(new InputStreamReader(
                        activity.getAssets().open("super_films.tsv"), "UTF-8"));
                String line;
                while ((line = reader.readLine()) != null) {
                    String[] f = line.split("\t", 3);
                    if (f.length != 3 || f[0].length() == 0) continue;
                    items.add(new Item(f[0], f[1], f[2]));
                }
                reader.close();
            } catch (Throwable failure) {
                error = "读取胶片清单失败: " + failure;
            }
            LinkedHashSet<String> set = new LinkedHashSet<String>();
            set.add("全部");
            for (Item item : items) set.add(item.category);
            categories.addAll(set);
        }

        boolean handle(KeyEvent event) {
            if (event.getAction() != KeyEvent.ACTION_DOWN) return true;
            int scan = event.getScanCode();
            int code = event.getKeyCode();
            if (scan == 514 || scan == 0x202 || code == KeyEvent.KEYCODE_BACK
                    || code == KeyEvent.KEYCODE_MENU) {
                close();
                return true;
            }
            if (scan == 103 || code == KeyEvent.KEYCODE_DPAD_UP
                    || scan == 526 || scan == 529 || scan == 634) {
                move(-1);
                return true;
            }
            if (scan == 108 || code == KeyEvent.KEYCODE_DPAD_DOWN
                    || scan == 525 || scan == 528 || scan == 635) {
                move(1);
                return true;
            }
            if (scan == 105 || code == KeyEvent.KEYCODE_DPAD_LEFT) {
                changeCategory(-1);
                return true;
            }
            if (scan == 106 || code == KeyEvent.KEYCODE_DPAD_RIGHT) {
                changeCategory(1);
                return true;
            }
            if (scan == 232 || code == KeyEvent.KEYCODE_DPAD_CENTER
                    || code == KeyEvent.KEYCODE_ENTER) {
                close();
                return true;
            }
            return true;
        }

        private List<Integer> filtered() {
            List<Integer> out = new ArrayList<Integer>();
            String wanted = categories.isEmpty() ? "全部" : categories.get(category);
            for (int i = 0; i < items.size(); i++) {
                if (wanted.equals("全部") || wanted.equals(items.get(i).category)) out.add(i);
            }
            return out;
        }

        private void changeCategory(int delta) {
            if (categories.isEmpty()) return;
            category = (category + delta + categories.size()) % categories.size();
            selected = 0;
            top = 0;
            render();
            applyCurrent();
        }

        private void move(int delta) {
            List<Integer> list = filtered();
            if (list.isEmpty()) return;
            selected += delta;
            if (selected < 0) selected = list.size() - 1;
            if (selected >= list.size()) selected = 0;
            if (selected < top) top = selected;
            if (selected >= top + 8) top = selected - 7;
            render();
            applyCurrent();
        }

        private void applyCurrent() {
            List<Integer> list = filtered();
            if (list.isEmpty()) return;
            Item item = items.get(list.get(selected));
            if (item.id.startsWith("lut:")) {
                setMenuState(true);
                SuperLut.select(activity, item.name, item.id.substring(4));
                applied = item.name;
                error = "";
                render();
                return;
            }
            SuperLut.stopAndClear(activity);
            try {
                setMenuState(true);
                Class<?> type = Class.forName(
                        "com.yuki.imaging.app.pictureeffectplus.shooting.camera.PictureEffectPlusController");
                Object controller = type.getMethod("getInstance").invoke(null);
                type.getMethod("setValue", String.class, String.class)
                        .invoke(controller, "ApplicationTop", item.id);
                error = "";
                applied = item.name;
                android.util.Log.i("SuperPicker", "apply " + item.id);
            } catch (Throwable failure) {
                error = "应用失败: " + failure;
                applied = "";
                android.util.Log.w("SuperPicker", "apply_failed " + item.id, failure);
                render();
            }
        }

        private void render() {
            if (text == null) return;
            StringBuilder out = new StringBuilder();
            out.append("A7R2 超级相机 · 胶片/配方\n\n");
            for (int i = 0; i < categories.size(); i++) {
                out.append(i == category ? "【" + categories.get(i) + "】"
                        : " " + categories.get(i) + " ");
            }
            out.append("\n\n");
            List<Integer> list = filtered();
            if (list.isEmpty()) {
                out.append("(此分类没有项目)\n");
            } else {
                int end = Math.min(top + 8, list.size());
                for (int i = top; i < end; i++) {
                    Item item = items.get(list.get(i));
                    out.append(i == selected ? "▶ " : "   ").append(item.name).append('\n');
                }
                out.append("\n").append(selected + 1).append(" / ").append(list.size()).append('\n');
            }
            if (applied.length() > 0) out.append("已选: ").append(applied).append('\n');
            if (error.length() > 0) out.append(error).append('\n');
            out.append("\n上下/转盘选择 · 左右换分类 · OK 关闭 · MENU/返回取消\n");
            out.append("当前选项会立即套用到取景器。\n");
            text.setText(out.toString());
        }
    }
}
