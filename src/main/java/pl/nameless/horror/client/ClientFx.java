package pl.nameless.horror.client;

import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.screens.GenericDirtMessageScreen;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.client.resources.sounds.SimpleSoundInstance;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.sounds.SoundEvent;

import java.util.Random;

/** Screen effects asked for by the server (/nameless fx ...). */
public final class ClientFx {
    private static int glitch, error, errorLen, purple, blackout, blackoutLen, timer, timerTtl;
    private static int meltdown, meltdownLen, theend, theendLen, hideChat;
    private static final Random RND = new Random();
    private static boolean kick, afterBoss1, show;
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
            case "blackout" -> {
                blackout = blackoutLen = Math.max(1, ticks);
                sound("blackout", 1.0F);
            }
            case "timer" -> {
                timer = ticks;
                timerTtl = 60;
            }
            case "crash" -> {
                DesktopFx.shake(Math.max(20, ticks / 2), 18);
                mc.setScreen(new CrashScreen(Math.max(40, ticks), false));
            }
            case "shutdown" -> {
                // after the first boss: errors, the wallpaper, then the game closes; the menu stays broken
                Corrupt.set(true);
                timer = 0;
                afterBoss1 = true;
                meltdown = meltdownLen = Math.max(100, ticks);
                sound("glitch.error", 0.7F);
                DesktopFx.prepareShow();
            }
            case "desk" -> {
                int stage = ticks >= 0 && ticks <= 5 ? ticks : 0;   // how late it is in the search
                glitch = Math.max(glitch, 8 + 3 * stage);
                sound("glitch.burst", 1.2F);
                DesktopFx.desk(stage);
            }
            case "hunt" -> {
                glitch = Math.max(glitch, 20);
                sound("glitch.burst", 0.7F);
                DesktopFx.hunt();
            }
            case "meltdown" -> {
                // the story is over (or failed): the next start of the game has a normal menu again
                Corrupt.set(false);
                timer = 0;
                afterBoss1 = false;
                meltdown = meltdownLen = Math.max(100, ticks);
                sound("glitch.error", 0.8F);
            }
            case "theend" -> theend = theendLen = Math.max(120, ticks);
            case "kick" -> kick = true;
            case "hidechat" -> hideChat = Math.max(hideChat, ticks);
            case "lockdown" -> lockdown();
            case "corrupt" -> Corrupt.set(true);
            case "restore" -> {
                Corrupt.set(false);
                DesktopFx.restoreWallpaper();
                clear();
            }
            default -> { }
        }
    }

    /** Cheats after the first boss: a glitch, the crash, and the game is gone. */
    static void lockdown() {
        Minecraft mc = Minecraft.getInstance();
        mc.tell(() -> {
            if (mc.screen instanceof CrashScreen) {
                return;
            }
            Corrupt.set(true);
            sound("glitch.error", 0.6F);
            sound("glitch.burst", 0.8F);
            DesktopFx.popup("LANTERN.exe - Access denied", "Cheats are disabled.\n\nHe does not play fair either.", false);
            DesktopFx.shake(60, 40);
            mc.setScreen(new CrashScreen(70, true, "// You can not cheat him.", "Description: cheats were blocked"));
        });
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

    private static void clear() {
        glitch = 0;
        error = 0;
        purple = 0;
        blackout = 0;
        timer = 0;
        meltdown = 0;
        theend = 0;
        hideChat = 0;
    }

    /** While something covers the whole screen the chat is hidden. */
    static boolean covered() {
        return hideChat > 0 || blackout > 0 || theend > 0 || meltdown > 0 || error > 0;
    }

    static void tick() {
        time++;
        DesktopFx.tick();                 // the shaking window goes on (and goes back) even in a menu
        Minecraft client = Minecraft.getInstance();
        if (kick) {
            kick = false;
            kickNow();
            return;
        }
        if (show) {
            show = false;
            leaveWorld(new DesktopShow(DesktopFx.allowed()));
            return;
        }
        if (client.level == null) {
            clear();
            return;
        }
        if (meltdown > 0) melt(client);   // even if an error window took the focus and paused the game
        if (client.isPaused()) {
            return;
        }
        if (theend > 0) theend--;
        if (hideChat > 0) hideChat--;
        if (glitch > 0) glitch--;
        if (error > 0) error--;
        if (purple > 0) purple--;
        if (blackout > 0) blackout--;
        if (timerTtl > 0 && --timerTtl == 0) timer = 0;
    }

    /** The game falls apart: glitches get longer and louder, then it "crashes" and really closes. */
    private static void melt(Minecraft mc) {
        meltdown--;
        float p = 1.0F - meltdown / (float) meltdownLen;
        int age = meltdownLen - meltdown;
        if (afterBoss1) {
            if (age == meltdownLen * 2 / 5) {
                DesktopFx.popup("LANTERN.exe - Application Error", "eli.exe has stopped working.\nThe world could not be saved from him.", false);
            } else if (age == meltdownLen * 3 / 5) {
                DesktopFx.shake(meltdownLen - age + 90, 34);
                DesktopFx.popup("eli.exe", "He remembers you now.", true);
            } else if (age == meltdownLen * 4 / 5) {
                DesktopFx.popup("LANTERN.exe - Fatal Error", "The door is open.\nIt can not be closed.", false);
            }
        } else {
            if (age == meltdownLen * 2 / 5) {
                DesktopFx.restoreWallpaper();
            } else if (age == meltdownLen / 2) {
                DesktopFx.shake(meltdownLen - age + 90, 34);
                DesktopFx.popup("LANTERN.exe", "Process eli.exe was terminated.\nThank you for remembering his name.", true);
            }
        }
        if (RND.nextFloat() < 0.04F + 0.35F * p * p) {
            glitch = Math.max(glitch, 3 + RND.nextInt(6 + (int) (28 * p)));
        }
        if (meltdown % Math.max(5, (int) (34 * (1.0F - p))) == 0) {
            sound(p > 0.55F && RND.nextBoolean() ? "glitch.error" : "glitch.burst", 0.6F + RND.nextFloat() * (0.3F + p));
        }
        if (meltdown == 0) {
            if (afterBoss1) {
                show = true;                       // the desktop show, then back in the broken menu
            } else {
                mc.setScreen(new CrashScreen(90, true));
            }
        }
    }

    /** Leaves the world exactly like "Save and Quit", but lands on the broken menu. */
    private static void kickNow() {
        if (Minecraft.getInstance().level != null) {
            leaveWorld(new CorruptedTitleScreen(true));
        }
    }

    private static void leaveWorld(Screen next) {
        Minecraft mc = Minecraft.getInstance();
        Corrupt.set(true);
        glitch = 0;
        error = 0;
        if (mc.level == null) {
            mc.setScreen(next);
            return;
        }
        boolean local = mc.isLocalServer();
        mc.level.disconnect();
        if (local) {
            mc.clearLevel(new GenericDirtMessageScreen(Component.translatable("menu.savingLevel")));
        } else {
            mc.clearLevel();
        }
        mc.setScreen(next);
    }

    static void render(GuiGraphics g, int w, int h) {
        g.pose().pushPose();
        g.pose().translate(0.0F, 0.0F, 400.0F);           // above the chat and everything else
        layers(g, w, h);
        g.pose().popPose();
    }

    private static void layers(GuiGraphics g, int w, int h) {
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
        if (meltdown > 0) {
            float p = 1.0F - meltdown / (float) meltdownLen;
            if (p > 0.3F) {
                errorFill(g, w, h, (p - 0.3F) / 0.7F);
            }
            if (p > 0.6F && RND.nextInt(9) == 0) {
                g.fill(0, 0, w, h, RND.nextBoolean() ? 0x99F700F2 : 0xCC000000);
            }
        }
        if (theend > 0) {
            theEnd(g, w, h);
        } else if (blackout > 0) {
            blackScreen(g, w, h);
        } else if (timer > 0) {
            clock(g, w / 2, 24, 2.0F);
        }
    }

    /** Black screen, the last words typed out letter by letter. */
    private static void theEnd(GuiGraphics g, int w, int h) {
        int age = theendLen - theend;
        int fade = theend < 40 ? theend * 255 / 40 : 255;
        g.fill(0, 0, w, h, fade << 24);
        if (age < 40 || fade < 16) {
            return;
        }
        Minecraft mc = Minecraft.getInstance();
        String full = "THE END...";
        String s = full.substring(0, Math.min(full.length(), (age - 40) / 7));
        g.pose().pushPose();
        g.pose().translate(w / 2.0F, h / 2.0F - 16, 0.0F);
        g.pose().scale(4.0F, 4.0F, 1.0F);
        g.drawString(mc.font, s, -mc.font.width(full) / 2, 0, fade << 24 | 0xFFFFFF, false);
        g.pose().popPose();
        if (age > 150) {
            g.drawCenteredString(mc.font, "He is not missing anymore.", w / 2, h / 2 + 28, fade << 24 | 0x9A8AB0);
        }
    }

    /** The screen after coming back: black, broken noise, the countdown appearing out of it. */
    private static void blackScreen(GuiGraphics g, int w, int h) {
        int age = blackoutLen - blackout;
        int alpha = blackout < 20 ? blackout * 12 : 255;
        g.fill(0, 0, w, h, alpha << 24);
        Random r = new Random(time / 2);
        if (r.nextInt(5) == 0 || age % 40 < 4) {
            bars(g, w, h, time, age % 40 < 4 ? 14 : 4);
        }
        Minecraft mc = Minecraft.getInstance();
        if (age > 40 && age < 90) {
            g.drawCenteredString(mc.font, "do you remember me?", w / 2, h / 2 - 4, 0xFF9030A0);
        }
        if (age > 90 && timer > 0) {
            clock(g, w / 2, h / 2 - 20, age < 100 ? 6.0F : 5.0F);
            if (age > 130) {
                g.drawCenteredString(mc.font, "YOU HAVE THREE DAYS", w / 2, h / 2 + 32, 0xFFFF55FF);
            }
        }
    }

    private static void clock(GuiGraphics g, int x, int y, float scale) {
        Minecraft mc = Minecraft.getInstance();
        String s = String.format("%02d:%02d", timer / 60, timer % 60);
        Random r = new Random(time / 3);
        if (r.nextInt(timer <= 300 ? 3 : timer <= 600 ? 6 : 14) == 0) {
            char[] c = s.toCharArray();
            String junk = "#?%8B\u2592\u2593";
            c[r.nextInt(c.length)] = junk.charAt(r.nextInt(junk.length()));
            s = new String(c);
        }
        int amp = timer <= 60 ? 3 : timer <= 300 ? 2 : timer <= 600 ? 1 : 0;       // the clock gets nervous
        int shake = amp > 0 ? r.nextInt(amp * 2 + 1) - amp : (r.nextInt(30) == 0 ? r.nextInt(5) - 2 : 0);
        g.pose().pushPose();
        g.pose().translate(x + shake, y, 0.0F);
        g.pose().scale(scale, scale, 1.0F);
        int half = mc.font.width(s) / 2;
        g.drawString(mc.font, s, -half - 1, 0, 0xFF00E5FF, false);
        g.drawString(mc.font, s, -half + 1, 0, 0xFFFF00DD, false);
        g.drawString(mc.font, s, -half, 0, timer <= 300 ? 0xFFFF3030 : 0xFFFFFFFF, false);
        if (r.nextInt(10) == 0) {
            g.fill(-half - 3, r.nextInt(8), half + 3, r.nextInt(8) + 1, 0x88000000);
        }
        g.pose().popPose();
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
    static void errorFill(GuiGraphics g, int w, int h, float p) {
        errorFill(g, w, h, p, time);
    }

    /** As above, but drawn as it looked at a given moment (the same moment again = a frozen picture). */
    static void errorFill(GuiGraphics g, int w, int h, float p, long at) {
        Random r = new Random(1234);
        int cell = 16;
        for (int x = 0; x < w; x += cell) {
            for (int y = 0; y < h; y += cell) {
                if (r.nextFloat() < p * p) {
                    missing(g, x, y, cell / 2);
                }
            }
        }
        bars(g, w, h, at, 14);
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
