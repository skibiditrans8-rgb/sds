package pl.nameless.horror.client;

import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.screens.GenericDirtMessageScreen;
import net.minecraft.client.resources.sounds.SimpleSoundInstance;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.sounds.SoundEvent;

import java.util.Random;

/** Screen effects asked for by the server (/nameless fx ...). */
public final class ClientFx {
    private static int glitch, error, errorLen, purple;
    private static boolean kick;
    private static long time;

    public static SimpleSoundInstance instance(String name, float pitch) {
        SoundEvent ev = SoundEvent.createVariableRangeEvent(new ResourceLocation("nameless", name));
        return SimpleSoundInstance.forUI(ev, pitch, 1.0F);
    }

    public static void sound(String name, float pitch) {
        Minecraft.getInstance().getSoundManager().play(instance(name, pitch));
    }

    public static void handle(String type, int ticks) {
        Minecraft mc = Minecraft.getInstance();
        switch (type) {
            case "glitch" -> {
                glitch = Math.max(glitch, ticks);
                sound("glitch.burst", 0.9F + (float) Math.random() * 0.2F);
            }
            case "error" -> {
                error = errorLen = Math.max(1, ticks);
                sound("glitch.error", 1.0F);
            }
            case "purple" -> purple = ticks;
            case "crash" -> mc.setScreen(new CrashScreen(Math.max(40, ticks)));
            case "kick" -> kick = true;
            case "corrupt" -> Corrupt.set(true);
            case "restore" -> {
                Corrupt.set(false);
                glitch = 0;
                error = 0;
                purple = 0;
            }
            default -> { }
        }
    }

    static void startGlitch(int ticks) {
        glitch = Math.max(glitch, ticks);
    }

    public static void openComputer(int chapter, int disks, int[] coords) {
        Minecraft.getInstance().setScreen(new ComputerScreen(chapter, disks, coords));
    }

    public static void reply(int code, int disks) {
        if (Minecraft.getInstance().screen instanceof ComputerScreen pc) {
            pc.reply(code, disks);
        }
    }

    static void tick() {
        time++;
        if (glitch > 0) glitch--;
        if (error > 0) error--;
        if (purple > 0) purple--;
        if (kick) {
            kick = false;
            kickNow();
        }
    }

    /** Leaves the world exactly like "Save and Quit", but lands on the broken menu. */
    private static void kickNow() {
        Minecraft mc = Minecraft.getInstance();
        Corrupt.set(true);
        glitch = 0;
        error = 0;
        if (mc.level == null) {
            return;
        }
        boolean local = mc.isLocalServer();
        mc.level.disconnect();
        if (local) {
            mc.clearLevel(new GenericDirtMessageScreen(Component.translatable("menu.savingLevel")));
        } else {
            mc.clearLevel();
        }
        mc.setScreen(new CorruptedTitleScreen(true));
    }

    static void render(GuiGraphics g, int w, int h) {
        if (purple > 0) {
            int a = Math.min(120, purple * 4) << 24;
            g.fillGradient(0, 0, w, h / 4, a | 0x3A0050, 0x003A0050);
            g.fillGradient(0, h * 3 / 4, w, h, 0x003A0050, a | 0x3A0050);
        }
        if (glitch > 0) {
            bars(g, w, h, time, Math.min(28, 6 + glitch));
        }
        if (error > 0) {
            errorFill(g, w, h, 1.0F - error / (float) errorLen);
        }
    }

    static void missing(GuiGraphics g, int x, int y, int s) {
        g.fill(x, y, x + s, y + s, 0xFFF700F2);
        g.fill(x + s, y, x + 2 * s, y + s, 0xFF000000);
        g.fill(x, y + s, x + s, y + 2 * s, 0xFF000000);
        g.fill(x + s, y + s, x + 2 * s, y + 2 * s, 0xFFF700F2);
    }

    /** Broken video: coloured bars and squares of the missing texture. */
    static void bars(GuiGraphics g, int w, int h, long t, int n) {
        Random r = new Random(t / 2 * 7919L);
        for (int i = 0; i < n; i++) {
            int y = r.nextInt(Math.max(1, h));
            int x = r.nextInt(Math.max(1, w)) - w / 4;
            int bw = 20 + r.nextInt(Math.max(1, w / 2));
            int bh = 1 + r.nextInt(i % 5 == 0 ? 18 : 5);
            int col = switch (r.nextInt(5)) {
                case 0 -> 0xAAF700F2;
                case 1 -> 0xCC000000;
                case 2 -> 0x5500E0FF;
                case 3 -> 0x66FF0040;
                default -> 0x40FFFFFF;
            };
            g.fill(x, y, x + bw, y + bh, col);
        }
        for (int i = 0; i < n / 5; i++) {
            missing(g, r.nextInt(Math.max(1, w)), r.nextInt(Math.max(1, h)), 3 + 2 * r.nextInt(5));
        }
    }

    /** The whole screen slowly turns into errors (p = 0..1). */
    private static void errorFill(GuiGraphics g, int w, int h, float p) {
        Random r = new Random(1234);
        int cell = 16;
        for (int x = 0; x < w; x += cell) {
            for (int y = 0; y < h; y += cell) {
                if (r.nextFloat() < p * p) {
                    missing(g, x, y, cell / 2);
                }
            }
        }
        bars(g, w, h, time, 14);
        int boxes = (int) (p * 9) + 1;
        Random q = new Random(99);
        Minecraft mc = Minecraft.getInstance();
        String[] lines = {"java.lang.NullPointerException", "Missing texture: eli.png", "world.dat is corrupted",
                "Cannot save level", "java.lang.OutOfMemoryError", "eli is null", "Exit code -1"};
        for (int i = 0; i < boxes; i++) {
            int bw = 170;
            int x = q.nextInt(Math.max(1, w - bw));
            int y = q.nextInt(Math.max(1, h - 50));
            g.fill(x, y, x + bw, y + 46, 0xFFC0C0C0);
            g.fill(x + 1, y + 1, x + bw - 1, y + 12, 0xFF800080);
            g.drawString(mc.font, "Error", x + 4, y + 3, 0xFFFFFFFF, false);
            g.fill(x + bw - 11, y + 2, x + bw - 2, y + 11, 0xFFC0C0C0);
            g.drawString(mc.font, "x", x + bw - 9, y + 2, 0xFF000000, false);
            g.fill(x + 6, y + 18, x + 18, y + 30, 0xFFD00000);
            g.drawString(mc.font, "!", x + 10, y + 20, 0xFFFFFFFF, false);
            g.drawString(mc.font, mc.font.plainSubstrByWidth(lines[(i + (int) (time / 7)) % lines.length], bw - 30),
                    x + 24, y + 20, 0xFF000000, false);
            g.fill(x + bw / 2 - 18, y + 33, x + bw / 2 + 18, y + 43, 0xFF909090);
            g.drawCenteredString(mc.font, "OK", x + bw / 2, y + 34, 0xFF000000);
        }
    }
}
