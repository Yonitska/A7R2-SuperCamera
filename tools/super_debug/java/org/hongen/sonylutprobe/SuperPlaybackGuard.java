package org.hongen.sonylutprobe;

/** Blocks app-level DISP/output toggles while the playback root is active. */
public final class SuperPlaybackGuard {
    private static volatile boolean active;

    private SuperPlaybackGuard() {}

    public static void set(boolean value) { active = value; }
    public static boolean active() { return active; }
}
