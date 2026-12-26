package pl.nameless.horror.client;

import com.sun.jna.Memory;
import com.sun.jna.Native;
import com.sun.jna.Pointer;
import com.sun.jna.WString;
import com.sun.jna.platform.win32.Advapi32Util;
import com.sun.jna.platform.win32.WinReg;
import com.sun.jna.win32.StdCallLibrary;
import net.minecraft.Util;
import net.minecraft.client.Minecraft;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.packs.resources.Resource;
import net.minecraftforge.fml.loading.FMLPaths;
import org.lwjgl.glfw.GLFW;
import org.lwjgl.util.tinyfd.TinyFileDialogs;
import pl.nameless.horror.NamelessMod;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.Optional;
import java.util.Random;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * The part of the horror that leaves the game: error windows, the desktop wallpaper and the shaking window.
 * Only after the player agreed on the ConsentScreen. Nothing is read or sent anywhere; the wallpaper is put back
 * after the story (or with the button in the broken menu).
 */
public final class DesktopFx {
    private static final Random RND = new Random();
    private static final String[][] RANDOM_ERRORS = {
            {"LANTERN.exe - Application Error", "The instruction at 0x00000666 referenced memory at 0x00000000.\nThe memory could not be remembered."},
            {"eli.exe", "eli.exe is not responding.\n\nIt is looking at you instead."},
            {"java.lang.NullPointerException", "Cannot invoke getName() because eli is null."},
            {"LANTERN.exe - System Warning", "The file face.png is open in another program.\nProgram: YOU"},
            {"LANTERN.exe", "do_not_look_behind_you.txt was modified just now."},
            {"eli.exe - Fatal Error", "Someone else is playing with you."}};

    // ------------------------------------------------------------------ the player's choice
    private static boolean loaded;
    private static Boolean choice;

    private static Path choiceFile() {
        return FMLPaths.CONFIGDIR.get().resolve("nameless_desktop.txt");
    }

    private static void load() {
        if (!loaded) {
            loaded = true;
            try {
                if (Files.exists(choiceFile())) {
                    choice = Files.readString(choiceFile()).startsWith("all");
                }
            } catch (IOException e) {
                NamelessMod.LOG.warn("Nameless: could not read the desktop choice", e);
            }
        }
    }

    static boolean asked() {
        load();
        return choice != null;
    }

    static boolean allowed() {
        load();
        return choice != null && choice;
    }

    static void choose(boolean all) {
        loaded = true;
        choice = all;
        try {
            Files.writeString(choiceFile(), (all ? "all" : "game")
                    + "\nall = errors, wallpaper and a shaking window; game = everything stays inside Minecraft."
                    + "\nDelete this file to be asked again.\n");
        } catch (IOException e) {
            NamelessMod.LOG.warn("Nameless: could not save the desktop choice", e);
        }
    }

    // ------------------------------------------------------------------ error windows
    private static final AtomicInteger OPEN = new AtomicInteger();

    static void popup(String title, String text, boolean warning) {
        if (!allowed() || OPEN.get() >= 3) {
            return;
        }
        OPEN.incrementAndGet();
        Thread t = new Thread(() -> {
            try {
                if (Util.getPlatform() == Util.OS.WINDOWS) {
                    // MB_OK | MB_ICONERROR / MB_ICONWARNING | MB_TOPMOST | MB_SETFOREGROUND
                    User32.get().MessageBoxW(null, new WString(text), new WString(title),
                            (warning ? 0x30 : 0x10) | 0x40000 | 0x10000);
                } else {
                    TinyFileDialogs.tinyfd_messageBox(title, text, "ok", warning ? "warning" : "error", true);
                }
            } catch (Throwable e) {
                NamelessMod.LOG.warn("Nameless: no error window", e);
            } finally {
                OPEN.decrementAndGet();
            }
        }, "Nameless popup");
        t.setDaemon(true);
        t.start();
    }

    static void randomPopup() {
        String[] e = RANDOM_ERRORS[RND.nextInt(RANDOM_ERRORS.length)];
        popup(e[0], e[1], RND.nextBoolean());
    }

    /** Something small from outside the game, now and then during the search. */
    static void desk() {
        if (!allowed()) {
            return;
        }
        int pick = RND.nextInt(5);
        if (pick <= 1) {
            randomPopup();
        } else if (pick <= 3) {
            shake(30 + RND.nextInt(20), 12);
        } else if (wallpaperChanged()) {
            flicker();
        } else {
            randomPopup();
        }
    }

    // ------------------------------------------------------------------ the shaking window
    private static final String[] TITLES = {"Minecraft 1.20.1 - ELI", "M#n?cr@ft - he sees you",
            "j@va.lang.NullP0interExcept10n", "DO NOT LOOK AWAY", "eli is here", "M1n3cr4ft ?.??.?/eli"};
    private static int shakeLeft, shakeAge, amplitude, homeX, homeY;
    private static boolean wasFullscreen, wasMaximized, moving, captured;

    static void shake(int ticks, int amp) {
        if (!allowed()) {
            return;
        }
        shakeLeft = Math.max(shakeLeft, ticks);
        amplitude = Math.max(amplitude, amp);
    }

    /** Puts the window back at once (used right before the game closes). */
    static void stopShake() {
        if (moving) {
            shakeLeft = 1;
            shakeAge = Math.max(shakeAge, 5);
            tick();
        }
    }

    static void tick() {
        if (shakeLeft <= 0 && !moving) {
            return;
        }
        Minecraft mc = Minecraft.getInstance();
        long window = mc.getWindow().getWindow();
        if (!moving) {
            moving = true;
            shakeAge = 0;
            wasMaximized = false;
            captured = false;
            wasFullscreen = mc.getWindow().isFullscreen();
            if (wasFullscreen) {
                mc.getWindow().toggleFullScreen();       // a fullscreen window cannot fly around
            }
            return;
        }
        shakeAge++;
        if (shakeAge == 2 && shakeLeft > 1) {
            wasMaximized = GLFW.glfwGetWindowAttrib(window, GLFW.GLFW_MAXIMIZED) == GLFW.GLFW_TRUE;
            if (wasMaximized) {
                GLFW.glfwRestoreWindow(window);
            }
        }
        if (shakeAge == 4) {
            int[] x = new int[1], y = new int[1];
            GLFW.glfwGetWindowPos(window, x, y);
            homeX = x[0];
            homeY = y[0];
            captured = true;
        }
        if (shakeAge <= 4) {
            return;
        }
        if (--shakeLeft > 0) {
            int dx = RND.nextInt(amplitude * 2 + 1) - amplitude;
            int dy = RND.nextInt(amplitude * 2 + 1) - amplitude;
            if (amplitude >= 30) {                       // big crash: it also flies across the screen
                dx += (int) (Math.sin(shakeAge * 0.31) * amplitude * 4);
                dy += (int) (Math.sin(shakeAge * 0.23) * amplitude * 2);
            }
            GLFW.glfwSetWindowPos(window, homeX + dx, Math.max(32, homeY + dy));
            if (shakeAge % 5 == 0) {
                mc.getWindow().setTitle(TITLES[RND.nextInt(TITLES.length)]);
            }
            return;
        }
        // back exactly where it was
        if (captured) {
            GLFW.glfwSetWindowPos(window, homeX, homeY);
        }
        captured = false;
        if (wasMaximized) {
            GLFW.glfwMaximizeWindow(window);
        }
        if (wasFullscreen && !mc.getWindow().isFullscreen()) {
            mc.getWindow().toggleFullScreen();
        }
        mc.updateTitle();
        moving = false;
        shakeLeft = 0;
        amplitude = 0;
    }

    // ------------------------------------------------------------------ the wallpaper (Windows)
    private static final ExecutorService WALL = Executors.newSingleThreadExecutor(r -> {
        Thread t = new Thread(r, "Nameless desktop");
        t.setDaemon(true);
        return t;
    });
    private static final String[] FRAMES = {"error", "glitch1", "glitch2", "glitch3"};

    private static Path dir() {
        return FMLPaths.CONFIGDIR.get().resolve("nameless");
    }

    /** Holds the path of the player's own wallpaper while ours is on the desktop. */
    private static Path stateFile() {
        return FMLPaths.CONFIGDIR.get().resolve("nameless_wallpaper.txt");
    }

    static boolean wallpaperChanged() {
        return Files.exists(stateFile());
    }

    private static boolean windows() {
        return Util.getPlatform() == Util.OS.WINDOWS;
    }

    private static boolean extract() {
        try {
            Files.createDirectories(dir());
            for (String f : FRAMES) {
                Optional<Resource> res = Minecraft.getInstance().getResourceManager()
                        .getResource(new ResourceLocation(NamelessMod.ID, "wallpaper/" + f + ".jpg"));
                if (res.isEmpty()) {
                    return false;
                }
                try (InputStream in = res.get().open()) {
                    Files.copy(in, dir().resolve(f + ".jpg"), StandardCopyOption.REPLACE_EXISTING);
                }
            }
            return true;
        } catch (IOException e) {
            NamelessMod.LOG.warn("Nameless: could not unpack the wallpaper", e);
            return false;
        }
    }

    /** The first time: remember the player's wallpaper, then glitch and keep the error one. */
    static void errorWallpaper() {
        if (!allowed() || !windows() || !extract()) {
            return;
        }
        WALL.execute(() -> {
            try {
                if (!Files.exists(stateFile())) {
                    if (slideshow()) {
                        return;                          // a slideshow or Spotlight could not be restored
                    }
                    String current = currentWallpaper();
                    backup();
                    Files.writeString(stateFile(), current);
                }
                frames("glitch1", "glitch2", "glitch3", "glitch1", "error", "glitch2", "error");
            } catch (Throwable e) {
                NamelessMod.LOG.warn("Nameless: wallpaper not changed", e);
            }
        });
    }

    static void flicker() {
        if (!allowed() || !windows() || !wallpaperChanged() || !extract()) {
            return;
        }
        WALL.execute(() -> {
            try {
                if (Files.exists(stateFile())) {
                    frames("glitch2", "glitch3", "error");
                }
            } catch (Throwable e) {
                NamelessMod.LOG.warn("Nameless: wallpaper flicker failed", e);
            }
        });
    }

    static void restoreWallpaper() {
        if (!windows() || !wallpaperChanged()) {
            return;
        }
        WALL.execute(() -> {
            try {
                if (!Files.exists(stateFile())) {
                    return;
                }
                String original = Files.readString(stateFile()).trim();
                Path backup = dir().resolve("wallpaper_before.jpg");
                boolean themeCopy = original.toLowerCase().contains("\\microsoft\\windows\\themes\\");
                if (original.isEmpty()) {
                    set("");                              // there was only a colour
                } else if (!themeCopy && Files.exists(Path.of(original))) {
                    set(original);
                } else if (Files.exists(backup)) {
                    set(backup.toAbsolutePath().toString());
                }
                Files.deleteIfExists(stateFile());
            } catch (Throwable e) {
                NamelessMod.LOG.warn("Nameless: wallpaper not restored", e);
            }
        });
    }

    private static void frames(String... names) throws InterruptedException {
        for (String n : names) {
            set(dir().resolve(n + ".jpg").toAbsolutePath().toString());
            Thread.sleep(500);
        }
    }

    private static boolean slideshow() {
        String key = "Software\\Microsoft\\Windows\\CurrentVersion\\Explorer\\Wallpapers";
        try {
            return Advapi32Util.registryValueExists(WinReg.HKEY_CURRENT_USER, key, "BackgroundType")
                    && Advapi32Util.registryGetIntValue(WinReg.HKEY_CURRENT_USER, key, "BackgroundType") >= 2;
        } catch (Throwable e) {
            return false;
        }
    }

    /** A copy of the picture Windows really shows, in case the original file is gone later. */
    private static void backup() {
        String appData = System.getenv("APPDATA");
        if (appData == null) {
            return;
        }
        try {
            Path shown = Path.of(appData, "Microsoft", "Windows", "Themes", "TranscodedWallpaper");
            if (Files.exists(shown)) {
                Files.copy(shown, dir().resolve("wallpaper_before.jpg"), StandardCopyOption.REPLACE_EXISTING);
            }
        } catch (IOException e) {
            NamelessMod.LOG.warn("Nameless: no wallpaper backup", e);
        }
    }

    private static String currentWallpaper() {
        Memory buf = new Memory(2048);
        buf.clear();
        User32.get().SystemParametersInfoW(0x0073, 1024, buf, 0);        // SPI_GETDESKWALLPAPER
        return buf.getWideString(0);
    }

    private static void set(String path) {
        // SPI_SETDESKWALLPAPER, SPIF_UPDATEINIFILE | SPIF_SENDCHANGE
        User32.get().SystemParametersInfoW(0x0014, 0, new WString(path), 0x01 | 0x02);
    }

    /** The few functions of user32.dll that are needed (only loaded on Windows). */
    public interface User32 extends StdCallLibrary {
        int SystemParametersInfoW(int action, int param, Pointer buffer, int flags);

        int SystemParametersInfoW(int action, int param, WString value, int flags);

        int MessageBoxW(Pointer owner, WString text, WString caption, int type);

        final class Holder {
            private static User32 instance;
        }

        static User32 get() {
            if (Holder.instance == null) {
                Holder.instance = Native.load("user32", User32.class);
            }
            return Holder.instance;
        }
    }
}
