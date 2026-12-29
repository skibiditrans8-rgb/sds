package pl.nameless.horror.client;

import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.network.chat.Component;
import org.lwjgl.glfw.GLFW;
import pl.nameless.horror.NamelessMod;

import java.util.Random;

/**
 * After the first boss: the game window goes away, the desktop is eaten by errors (the player's wallpaper breaks frame
 * by frame, error windows pop up everywhere), then everything locks up and a FAKE blue screen shows, and the player is
 * back in Minecraft, in the broken menu. Without the permission for the desktop it all stays inside the window.
 * Nothing is deleted or damaged; Esc closes the blue screen.
 */
public class DesktopShow extends Screen {
    private static final int DESKTOP_END = 250;
    /** Ticks of the locked up picture, the black flash, the blue screen and the black "restart". */
    private static final int FREEZE = 28, FLASH = 6, STOP = 200, REBOOT = 36;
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
        int t = age - blueStart;
        if (t == 0) {
            DesktopFx.stopShake();
            DesktopFx.closePopups();
            minecraft.getSoundManager().stop();
            BlueScreen.buzz(FREEZE * 50);
        }
        minecraft.getToasts().clear();
        GLFW.glfwSetInputMode(window(), GLFW.GLFW_CURSOR, GLFW.GLFW_CURSOR_HIDDEN);
        if (t >= FREEZE + FLASH + STOP + REBOOT) {
            finish();
        }
    }

    @Override
    public boolean keyPressed(int key, int scan, int modifiers) {
        if (key == GLFW.GLFW_KEY_ESCAPE && age >= blueStart) {
            finish();                                    // the way out for anyone who really got scared
            return true;
        }
        return super.keyPressed(key, scan, modifiers);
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
                if (!minecraft.getWindow().isFullscreen()) {
                    minecraft.getWindow().toggleFullScreen();      // the screen to come covers everything
                }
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
        BlueScreen.release();
    }

    @Override
    public void render(GuiGraphics g, int mx, int my, float partialTick) {
        int t = age - blueStart;
        if (t < 0) {
            g.fill(0, 0, width, height, 0xFF000000);
            ClientFx.errorFill(g, width, height, Math.min(1.0F, age / (float) blueStart));
        } else if (t < FREEZE) {
            // the picture stands still, as when a computer locks up
            if (!desktop || !BlueScreen.frozen(g, DesktopFx.eatenDesktop())) {
                g.fill(0, 0, width, height, 0xFF000000);
                ClientFx.errorFill(g, width, height, 1.0F, 0L);
            }
        } else if (t < FREEZE + FLASH || t >= FREEZE + FLASH + STOP) {
            g.fill(0, 0, width, height, 0xFF000000);
        } else {
            int p = t - FREEZE - FLASH;
            BlueScreen.stop(g, p < 30 ? 0 : p < 68 ? 20 : p < 108 ? 45 : p < 150 ? 75 : 100);
        }
    }
}
