package pl.nameless.horror.client;

import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.network.chat.Component;
import net.minecraft.util.FormattedCharSequence;
import org.lwjgl.glfw.GLFW;
import pl.nameless.horror.NamelessMod;

import java.util.Random;

/**
 * After the first boss: the game window goes away, the desktop is eaten by errors (the player's wallpaper breaks frame
 * by frame, error windows pop up everywhere), then a FAKE blue screen, and the player is back in Minecraft, in the
 * broken menu. Without the permission for the desktop it all stays inside the window. Nothing is deleted or damaged.
 */
public class DesktopShow extends Screen {
    private static final int DESKTOP_END = 250, BLUE = 180;
    private static final int[] POPUP_AT = {40, 60, 76, 90, 102, 113, 123, 132, 141, 149, 157, 164, 171, 178, 184, 190};
    private static final String[][] POPUPS = {
            {"LANTERN.exe - Application Error", "The desktop could not be read.\nSomething is eating it."},
            {"eli.exe", "He is on your screen now."},
            {"memory.dll - Bad Image", "memory.dll contains someone who should not be here."},
            {"world.dat", "Your world is being remembered by someone else."},
            {"face.png", "Open with...\n\nYOU"},
            {"java.lang.NullPointerException", "eli is null.\neli was never null."},
            {"eli.exe - Fatal Error", "Do not turn around."},
            {"LANTERN.exe - Warning", "Your wallpaper was changed by: eli"}};

    private final boolean desktop;
    private final int blueStart;
    private final Random rnd = new Random();
    private int age, popups, frame;
    private boolean wasFullscreen, iconified;

    public DesktopShow(boolean desktop) {
        super(Component.literal("Nameless"));
        this.desktop = desktop;
        this.blueStart = desktop ? DESKTOP_END : 110;
    }

    @Override
    public boolean shouldCloseOnEsc() {
        return false;
    }

    private long window() {
        return minecraft.getWindow().getWindow();
    }

    @Override
    public void tick() {
        age++;
        minecraft.getMusicManager().stopPlaying();
        if (age < blueStart) {
            if (desktop) {
                desktopPhase();
            } else if (age % 14 == 1) {
                ClientFx.sound(rnd.nextBoolean() ? "glitch.error" : "glitch.burst", 0.7F + rnd.nextFloat() * 0.6F);
            }
            return;
        }
        if (age == blueStart) {
            minecraft.getSoundManager().stop();
            ClientFx.sound("glitch.error", 0.5F);
            GLFW.glfwSetInputMode(window(), GLFW.GLFW_CURSOR, GLFW.GLFW_CURSOR_HIDDEN);
        }
        if (desktop && age == blueStart + 6 && !minecraft.getWindow().isFullscreen()) {
            minecraft.getWindow().toggleFullScreen();
        }
        if (age >= blueStart + BLUE) {
            finish();
        }
    }

    private void desktopPhase() {
        try {
            if (age == 8) {
                DesktopFx.stopShake();
            }
            if (age == 14) {
                wasFullscreen = minecraft.getWindow().isFullscreen();
                iconified = true;
                GLFW.glfwIconifyWindow(window());
            }
            if (age >= 30 && age <= 228 && (age - 30) % 22 == 0) {
                DesktopFx.showFrame(++frame);
                ClientFx.sound("glitch.burst", 0.6F + rnd.nextFloat() * 0.8F);
            }
            if (popups < POPUP_AT.length && age == POPUP_AT[popups]) {
                String[] p = POPUPS[popups % POPUPS.length];
                String title = popups < POPUPS.length ? p[0] : p[0] + " (2)";
                DesktopFx.popupAt(title, p[1], popups % 3 == 1, rnd.nextFloat(), rnd.nextFloat());
                popups++;
                ClientFx.sound("menu.error" + (1 + rnd.nextInt(3)), 0.7F + rnd.nextFloat() * 0.6F);
            }
            if (age == DESKTOP_END - 18) {
                DesktopFx.closePopups();
            }
            if (age == DESKTOP_END - 10) {
                DesktopFx.showEnd();
                GLFW.glfwRestoreWindow(window());
                // on top of everything even when Windows does not give the focus back
                GLFW.glfwSetWindowAttrib(window(), GLFW.GLFW_FLOATING, GLFW.GLFW_TRUE);
                GLFW.glfwFocusWindow(window());
                iconified = false;
            }
        } catch (Throwable e) {
            NamelessMod.LOG.warn("Nameless: the desktop show failed", e);
        }
    }

    private void finish() {
        GLFW.glfwSetInputMode(window(), GLFW.GLFW_CURSOR, GLFW.GLFW_CURSOR_NORMAL);
        GLFW.glfwSetWindowAttrib(window(), GLFW.GLFW_FLOATING, GLFW.GLFW_FALSE);
        if (desktop && !wasFullscreen && minecraft.getWindow().isFullscreen()) {
            minecraft.getWindow().toggleFullScreen();
        }
        ClientFx.sound("glitch.burst", 0.8F);
        minecraft.setScreen(new CorruptedTitleScreen(false));
    }

    @Override
    public void removed() {
        if (iconified) {
            iconified = false;
            GLFW.glfwRestoreWindow(window());
        }
        GLFW.glfwSetInputMode(window(), GLFW.GLFW_CURSOR, GLFW.GLFW_CURSOR_NORMAL);
        GLFW.glfwSetWindowAttrib(window(), GLFW.GLFW_FLOATING, GLFW.GLFW_FALSE);
    }

    @Override
    public void render(GuiGraphics g, int mx, int my, float partialTick) {
        if (age < blueStart) {
            g.fill(0, 0, width, height, 0xFF000000);
            ClientFx.errorFill(g, width, height, Math.min(1.0F, age / (float) blueStart));
        } else {
            blueScreen(g, age - blueStart);
        }
    }

    /** A fake blue screen: our own words, it goes away by itself. */
    private void blueScreen(GuiGraphics g, int t) {
        g.fill(0, 0, width, height, 0xFF0B66C3);
        if (t > BLUE - 8) {
            g.fill(0, 0, width, height, 0xFF000000);
            return;
        }
        int x = width / 10;
        int y = Math.max(8, height / 8);
        big(g, ":(", x, y, 6.0F);
        int ty = y + 62;
        int wide = width - 2 * x;
        ty = text(g, "Your world ran into a problem and has to restart.", x, ty, wide);
        ty = text(g, "Something inside it is still collecting your memories.", x, ty, wide) + 8;
        int percent = Math.min(100, t < 60 ? t / 3 : t < 90 ? 20 : 20 + (t - 90));
        ty = text(g, percent + "% remembered", x, ty, wide) + 12;
        for (int i = 0; i < 6; i++) {
            for (int j = 0; j < 6; j++) {
                if (((i * 7 + j * 5 + i * j) & 2) == 0) {
                    g.fill(x + i * 5, ty + j * 5, x + i * 5 + 5, ty + j * 5 + 5, 0xFFFFFFFF);
                }
            }
        }
        g.drawString(font, "Stop code: HE_REMEMBERS_YOU", x + 40, ty + 4, 0xFFFFFFFF, false);
        g.drawString(font, "What failed: eli.sys", x + 40, ty + 18, 0xFFFFFFFF, false);
        if (t > 70) {
            g.drawString(font, "(Fake screen from the horror game Nameless. Your computer is fine.)",
                    x, height - 14, 0xFFB8D4F0, false);
        }
        if (t > BLUE - 40 && rnd.nextInt(5) == 0) {
            ClientFx.bars(g, width, height, t, 16);
        }
    }

    private void big(GuiGraphics g, String s, int x, int y, float scale) {
        g.pose().pushPose();
        g.pose().translate(x, y, 0.0F);
        g.pose().scale(scale, scale, 1.0F);
        g.drawString(font, s, 0, 0, 0xFFFFFFFF, false);
        g.pose().popPose();
    }

    private int text(GuiGraphics g, String s, int x, int y, int wide) {
        for (FormattedCharSequence line : font.split(Component.literal(s), wide)) {
            g.drawString(font, line, x, y, 0xFFFFFFFF, false);
            y += 12;
        }
        return y;
    }
}
