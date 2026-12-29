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
import org.lwjgl.PointerBuffer;
import org.lwjgl.glfw.GLFW;
import org.lwjgl.glfw.GLFWVidMode;
import org.lwjgl.util.tinyfd.TinyFileDialogs;
import pl.nameless.horror.NamelessMod;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.Optional;
import java.util.Random;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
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
            {"eli.exe - Fatal Error", "Someone else is playing with you."},
            {"explorer.exe", "The folder C:\\Users\\You is not yours anymore."},
            {"LANTERN.exe - Error", "Access to your memory was denied.\nHe already has it."},
            {"LANTERN Security", "A visitor was found on this device.\nQuarantine failed."},
            {"eli.exe", "Why do you keep looking at the clock?"},
            {"webcam.dll", "No camera is needed.\nHe can see you anyway."},
            {"LANTERN.exe - Low memory", "Close some memories and try again.\nYou can not close this one."},
            {"C:\\eli\\nameless.tmp", "The file can not be deleted.\nIt is crying."},
            {"System", "Something is typing from your keyboard."},
            {"eli.exe - Warning", "Time is running out.\nHe is getting faster."}};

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
                    String answer = Files.readString(choiceFile());
                    if (answer.startsWith("all-3") || answer.startsWith("game-3")) {
                        choice = answer.startsWith("all-3");
                    }                                  // an older answer: the list has grown, ask again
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
            Files.writeString(choiceFile(), (all ? "all-3" : "game-3")
                    + "\nall = errors, desktop slideshow, wallpaper, shaking window; game = everything stays inside Minecraft."
                    + "\nDelete this file to be asked again.\n");
        } catch (IOException e) {
            NamelessMod.LOG.warn("Nameless: could not save the desktop choice", e);
        }
    }

    // ------------------------------------------------------------------ error windows
    private static final AtomicInteger OPEN = new AtomicInteger();
    private static final ConcurrentLinkedQueue<String> TITLES_OPEN = new ConcurrentLinkedQueue<>();

    private static final int MAX_OPEN = 6;
    private static final ScheduledExecutorService LATER = Executors.newSingleThreadScheduledExecutor(r -> {
        Thread t = new Thread(r, "Nameless popup timer");
        t.setDaemon(true);
        return t;
    });

    /** A window of the random kind: it goes away by itself after a while, so they can keep coming. */
    static void popup(String title, String text, boolean warning) {
        if (!allowed() || OPEN.get() >= MAX_OPEN) {
            return;
        }
        OPEN.incrementAndGet();
        show(title, text, warning);
        closeLater(title);
    }

    private static void closeLater(String title) {
        if (!windows()) {
            return;
        }
        LATER.schedule(() -> {
            try {
                Pointer box = User32.get().FindWindowW(new WString("#32770"), new WString(title));
                if (box != null) {
                    User32.get().PostMessageW(box, 0x0010, null, null);
                }
            } catch (Throwable e) {
                NamelessMod.LOG.warn("Nameless: could not close an error window", e);
            }
        }, 12 + RND.nextInt(7), TimeUnit.SECONDS);
    }

    /** Several at once, scattered over the screen. */
    static void errors(int n) {
        for (int i = 0; i < n && allowed() && OPEN.get() < MAX_OPEN; i++) {
            String[] e = RANDOM_ERRORS[RND.nextInt(RANDOM_ERRORS.length)];
            popupAt(e[0], e[1], RND.nextBoolean(), RND.nextFloat(), RND.nextFloat());
            closeLater(e[0]);
        }
    }

    /** A fullscreen game is minimised by an error window: bring it back once they are all gone. */
    private static void comeBack() {
        Minecraft mc = Minecraft.getInstance();
        if (phase != Phase.IDLE || mc.screen instanceof DesktopShow) {
            return;
        }
        long window = mc.getWindow().getWindow();
        if (GLFW.glfwGetWindowAttrib(window, GLFW.GLFW_ICONIFIED) == GLFW.GLFW_TRUE) {
            GLFW.glfwRestoreWindow(window);
            GLFW.glfwFocusWindow(window);
        }
    }

    private static void show(String title, String text, boolean warning) {
        TITLES_OPEN.add(title);
        Minecraft mc = Minecraft.getInstance();
        boolean wasActive = mc.isWindowActive();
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
                TITLES_OPEN.remove(title);
                if (OPEN.updateAndGet(n -> Math.max(0, n - 1)) == 0 && wasActive) {
                    mc.execute(DesktopFx::comeBack);
                }
            }
        }, "Nameless popup");
        t.setDaemon(true);
        t.start();
    }

    /** An error window at a place on the screen (fx, fy = 0..1). Used by the desktop show. */
    static void popupAt(String title, String text, boolean warning, float fx, float fy) {
        if (!allowed()) {
            return;
        }
        if (!windows()) {
            popup(title, text, warning);                 // elsewhere they can not be moved or closed: only a few
            return;
        }
        if (TITLES_OPEN.size() >= 18) {
            return;
        }
        OPEN.incrementAndGet();
        show(title, text, warning);
        int w = User32.get().GetSystemMetrics(0), h = User32.get().GetSystemMetrics(1);
        int x = (int) (fx * Math.max(1, w - 420)), y = (int) (fy * Math.max(1, h - 220));
        Thread mover = new Thread(() -> {
            try {
                for (int i = 0; i < 25; i++) {
                    Thread.sleep(40);
                    Pointer box = User32.get().FindWindowW(new WString("#32770"), new WString(title));
                    if (box != null) {
                        // HWND_TOPMOST, SWP_NOSIZE | SWP_NOACTIVATE
                        User32.get().SetWindowPos(box, Pointer.createConstant(-1), x, y, 0, 0, 0x0001 | 0x0010);
                        return;
                    }
                }
            } catch (Throwable e) {
                NamelessMod.LOG.warn("Nameless: could not move an error window", e);
            }
        }, "Nameless popup place");
        mover.setDaemon(true);
        mover.start();
    }

    /** Closes the error windows of the mod (WM_CLOSE to each of them). */
    static void closePopups() {
        if (!windows()) {
            return;
        }
        Thread closer = new Thread(() -> {
            try {
                for (int round = 0; round < 6 && !TITLES_OPEN.isEmpty(); round++) {
                    for (String title : TITLES_OPEN.toArray(new String[0])) {
                        Pointer box = User32.get().FindWindowW(new WString("#32770"), new WString(title));
                        if (box != null) {
                            User32.get().PostMessageW(box, 0x0010, null, null);
                        }
                    }
                    Thread.sleep(60);
                }
            } catch (Throwable e) {
                NamelessMod.LOG.warn("Nameless: could not close the error windows", e);
            }
        }, "Nameless popup close");
        closer.setDaemon(true);
        closer.start();
    }

    static void randomPopup() {
        String[] e = RANDOM_ERRORS[RND.nextInt(RANDOM_ERRORS.length)];
        popup(e[0], e[1], RND.nextBoolean());
    }

    /** Something from outside the game during the search. The stage (0..5) grows as the time runs out. */
    static void desk(int stage) {
        int pick = RND.nextInt(10);
        if (pick <= 2) {
            errors(1 + (stage >= 2 ? 1 : 0));
        } else if (pick <= 4) {
            shake(60 + 10 * stage, 22 + 4 * stage);
        } else if (pick <= 8) {
            shake(50 + 8 * stage, 20 + 3 * stage);
            errors(1 + (stage + 1) / 3);
        } else {
            if (wallpaperChanged()) {
                flicker();
            }
            shake(30 + 6 * stage, 14 + 3 * stage);
            errors(1 + stage / 2);
        }
    }

    /** He starts hunting: an error window and everything trembles. */
    static void hunt() {
        if (RND.nextInt(3) != 0) {
            popup("eli.exe - Warning", RND.nextBoolean() ? "He found you.\nDo not let him come closer."
                    : "Something is moving near your world.\nIt knows where you are.", true);
        }
        shake(70, 30);
    }

    // ------------------------------------------------------------------ the shaking window
    private static final String[] TITLES = {"Minecraft 1.20.1 - ELI", "M#n?cr@ft - he sees you",
            "j@va.lang.NullP0interExcept10n", "DO NOT LOOK AWAY", "eli is here", "M1n3cr4ft ?.??.?/eli"};

    private enum Phase { IDLE, PREPARE, SHAKE }

    private static Phase phase = Phase.IDLE;
    private static int shakeLeft, shakeAge, amplitude, homeX, homeY, homeW, homeH, baseX, baseY;
    private static int workX, workY, workW, workH, camera, cameraAmp;
    private static boolean wasFullscreen, wasMaximized, captured;

    /** The view inside the game trembles for everyone; the window itself only when the player agreed. */
    static void shake(int ticks, int amp) {
        camera = Math.max(camera, ticks);
        cameraAmp = Math.max(cameraAmp, amp);
        if (allowed()) {
            shakeLeft = Math.max(shakeLeft, ticks);
            amplitude = Math.max(amplitude, amp);
        }
    }

    /** How hard the camera should tremble right now (0 = not at all). */
    static float cameraShake() {
        return camera <= 0 ? 0F : Math.min(3F, cameraAmp / 14F) * Math.min(1F, camera / 20F);
    }

    /** Puts the window back at once (used right before the game closes). */
    static void stopShake() {
        camera = cameraAmp = shakeLeft = amplitude = 0;
        if (phase != Phase.IDLE) {
            try {
                restore();
            } catch (Throwable e) {
                NamelessMod.LOG.warn("Nameless: the window could not be put back", e);
            }
            phase = Phase.IDLE;
        }
    }

    static void tick() {
        if (camera > 0 && --camera == 0) {
            cameraAmp = 0;
        }
        if (phase == Phase.IDLE && shakeLeft <= 0) {
            return;
        }
        Minecraft mc = Minecraft.getInstance();
        long window = mc.getWindow().getWindow();
        try {
            switch (phase) {
                case IDLE -> begin(mc);
                case PREPARE -> prepare(mc, window);
                case SHAKE -> move(mc, window);
            }
        } catch (Throwable e) {
            NamelessMod.LOG.warn("Nameless: the window can not be shaken", e);
            shakeLeft = amplitude = 0;
            phase = Phase.IDLE;
        }
    }

    private static void begin(Minecraft mc) {
        phase = Phase.PREPARE;
        shakeAge = 0;
        captured = false;
        wasMaximized = false;
        wasFullscreen = mc.getWindow().isFullscreen();
        if (wasFullscreen) {
            mc.getWindow().toggleFullScreen();           // a fullscreen window cannot fly around
        }
    }

    /** Waits until the window really is an ordinary one, then makes it smaller so there is room to move. */
    private static void prepare(Minecraft mc, long window) {
        shakeAge++;
        if (shakeAge < 30 && GLFW.glfwGetWindowAttrib(window, GLFW.GLFW_ICONIFIED) == GLFW.GLFW_TRUE) {
            GLFW.glfwRestoreWindow(window);
            return;
        }
        if (shakeAge < 30 && GLFW.glfwGetWindowAttrib(window, GLFW.GLFW_MAXIMIZED) == GLFW.GLFW_TRUE) {
            wasMaximized = true;
            GLFW.glfwRestoreWindow(window);
            return;
        }
        if (GLFW.glfwGetWindowMonitor(window) != 0L) {   // still fullscreen
            if (shakeAge == 10) {
                GLFW.glfwSetWindowMonitor(window, 0L, 80, 80, 1280, 720, GLFW.GLFW_DONT_CARE);
            }
            if (shakeAge < 20) {
                return;
            }
        }
        if (shakeAge <= 4) {
            return;
        }
        int[] x = new int[1], y = new int[1], w = new int[1], h = new int[1];
        GLFW.glfwGetWindowPos(window, x, y);
        GLFW.glfwGetWindowSize(window, w, h);
        homeX = x[0];
        homeY = y[0];
        homeW = w[0];
        homeH = h[0];
        captured = true;
        workArea(homeX + homeW / 2, homeY + homeH / 2);
        int sw = Math.max(640, Math.min(homeW, workW * 7 / 10));
        int sh = Math.max(360, Math.min(homeH, workH * 7 / 10));
        baseX = workX + Math.max(0, (workW - sw) / 2);
        baseY = workY + Math.max(0, (workH - sh) / 2);
        GLFW.glfwSetWindowSize(window, sw, sh);
        GLFW.glfwSetWindowPos(window, baseX, baseY);
        GLFW.glfwFocusWindow(window);
        NamelessMod.LOG.info("Nameless: the window shakes ({}x{} at {},{}, strength {})", sw, sh, baseX, baseY,
                amplitude);
        phase = Phase.SHAKE;
        shakeAge = 0;
    }

    private static void workArea(int cx, int cy) {
        long chosen = GLFW.glfwGetPrimaryMonitor();
        int[] x = new int[1], y = new int[1], w = new int[1], h = new int[1];
        PointerBuffer monitors = GLFW.glfwGetMonitors();
        for (int i = 0; monitors != null && i < monitors.limit(); i++) {
            GLFW.glfwGetMonitorWorkarea(monitors.get(i), x, y, w, h);
            if (cx >= x[0] && cx < x[0] + w[0] && cy >= y[0] && cy < y[0] + h[0]) {
                chosen = monitors.get(i);
            }
        }
        GLFW.glfwGetMonitorWorkarea(chosen, x, y, w, h);
        workX = x[0];
        workY = y[0];
        workW = w[0];
        workH = h[0];
    }

    /** Jitter plus a swing across the whole screen; a stronger shake swings further. */
    private static void move(Minecraft mc, long window) {
        if (--shakeLeft <= 0) {
            restore();
            phase = Phase.IDLE;
            shakeLeft = amplitude = 0;
            return;
        }
        shakeAge++;
        double swing = Math.min(1.0, amplitude / 40.0);
        int dx = RND.nextInt(amplitude * 2 + 1) - amplitude
                + (int) (Math.sin(shakeAge * 0.31) * (baseX - workX) * swing);
        int dy = RND.nextInt(amplitude * 2 + 1) - amplitude
                + (int) (Math.sin(shakeAge * 0.23) * (baseY - workY) * swing);
        GLFW.glfwSetWindowPos(window, baseX + dx, Math.max(workY + 32, baseY + dy));
        if (shakeAge % 4 == 0) {
            mc.getWindow().setTitle(TITLES[RND.nextInt(TITLES.length)]);
        }
    }

    /** Back exactly where it was. */
    private static void restore() {
        Minecraft mc = Minecraft.getInstance();
        long window = mc.getWindow().getWindow();
        if (captured) {
            GLFW.glfwSetWindowSize(window, homeW, homeH);
            GLFW.glfwSetWindowPos(window, homeX, homeY);
        }
        captured = false;
        if (wasMaximized) {
            GLFW.glfwMaximizeWindow(window);
        }
        if (wasFullscreen && !mc.getWindow().isFullscreen()) {
            mc.getWindow().toggleFullScreen();
        }
        wasMaximized = wasFullscreen = false;
        mc.updateTitle();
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

    private static final int SHOW_FRAMES = 10;
    private static volatile int showFrames;          // how many eaten copies of the player's wallpaper are ready

    /** Remembers the player's wallpaper. False when it could not be put back later (then it is left alone). */
    private static boolean remember() throws IOException {
        if (!Files.exists(stateFile())) {
            if (slideshow()) {
                return false;                        // a slideshow or Spotlight could not be restored
            }
            String current = currentWallpaper();
            backup();
            Files.writeString(stateFile(), current);
        }
        return true;
    }

    /** The last picture of the eaten desktop, or null when it was never drawn. */
    static Path eatenDesktop() {
        Path p = dir().resolve("show" + SHOW_FRAMES + ".jpg");
        return showFrames > 0 && Files.exists(p) ? p : null;
    }

    /** Before the desktop show: remember the wallpaper and draw the frames in which it gets eaten. */
    static void prepareShow() {
        showFrames = 0;
        if (!allowed() || !windows() || !extract()) {
            return;
        }
        GLFWVidMode mode = GLFW.glfwGetVideoMode(GLFW.glfwGetPrimaryMonitor());
        int w = mode == null ? 1920 : mode.width(), h = mode == null ? 1080 : mode.height();
        WALL.execute(() -> {
            try {
                if (remember()) {
                    WallArt.make(dir(), dir().resolve("wallpaper_before.jpg"), w, h, SHOW_FRAMES);
                    showFrames = SHOW_FRAMES;
                }
            } catch (Throwable e) {
                NamelessMod.LOG.warn("Nameless: could not draw the wallpaper frames", e);
            }
        });
    }

    /** Frame 1..10 of the show (the built-in broken pictures when the drawn ones are not there). */
    static void showFrame(int n) {
        if (!allowed() || !windows()) {
            return;
        }
        WALL.execute(() -> {
            try {
                if (Files.exists(stateFile())) {
                    Path drawn = dir().resolve("show" + Math.min(n, SHOW_FRAMES) + ".jpg");
                    Path picture = showFrames > 0 && Files.exists(drawn) ? drawn
                            : dir().resolve(FRAMES[n % FRAMES.length] + ".jpg");
                    set(picture.toAbsolutePath().toString());
                }
            } catch (Throwable e) {
                NamelessMod.LOG.warn("Nameless: wallpaper not changed", e);
            }
        });
    }

    /** After the show the desktop keeps the error wallpaper (until the story is over). */
    static void showEnd() {
        if (!allowed() || !windows()) {
            return;
        }
        WALL.execute(() -> {
            try {
                if (Files.exists(stateFile())) {
                    set(dir().resolve("error.jpg").toAbsolutePath().toString());
                }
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

        Pointer FindWindowW(WString className, WString windowName);

        boolean SetWindowPos(Pointer window, Pointer after, int x, int y, int cx, int cy, int flags);

        boolean PostMessageW(Pointer window, int message, Pointer wParam, Pointer lParam);

        int GetSystemMetrics(int index);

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
