package pl.nameless.horror.client;

import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.screens.OptionsScreen;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.client.gui.screens.worldselection.SelectWorldScreen;
import net.minecraft.client.resources.sounds.SoundInstance;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraftforge.client.gui.ModListScreen;

import java.util.Random;

/** The broken main menu after the first ending: purple and black, errors, strange sounds. */
public class CorruptedTitleScreen extends Screen {
    private static final ResourceLocation LOGO = new ResourceLocation("textures/gui/title/minecraft.png");
    private static final String[] LABELS = {"Singleplayer", "java.net.SocketException",
            "java.lang.NullPointerException", "Mods", "Options...", "Quit Game"};
    private static final String[] SPLASH = {"ELI IS STILL HERE", "do not look away", "null", "who is watching?",
            "he remembers you", "1011010 0110", "it grins"};
    private static final String[] POPUPS = {
            "java.net.SocketException: Connection reset by eli",
            "java.lang.NullPointerException: name of player is null"};

    private static boolean greeted;
    private final Random rnd = new Random();
    private int ticks, nextError, popup = -1, splash;
    private SoundInstance ambient;

    public CorruptedTitleScreen(boolean justKicked) {
        super(Component.literal("Nameless"));
        nextError = justKicked ? 5 : 40;
        splash = rnd.nextInt(SPLASH.length);
    }

    @Override
    public boolean shouldCloseOnEsc() {
        return false;
    }

    @Override
    protected void init() {
        if (!greeted) {                   // once per start of the game, an error window "from outside"
            greeted = true;
            DesktopFx.popup("eli.exe", "You came back.", true);
        }
    }

    private int[] restoreRect() {
        return new int[]{width - 134, 4, 130, 16};
    }

    @Override
    public void tick() {
        ticks++;
        minecraft.getMusicManager().stopPlaying();
        if (ambient == null || ticks % 400 == 0) {
            ambient = ClientFx.instance("menu.ambient", 1.0F);
            minecraft.getSoundManager().play(ambient);
        }
        if (--nextError <= 0) {
            ClientFx.sound("menu.error" + (1 + rnd.nextInt(3)), 0.75F + rnd.nextFloat() * 0.5F);
            nextError = 40 + rnd.nextInt(110);
        }
        if (ticks % 90 == 0) {
            splash = rnd.nextInt(SPLASH.length);
        }
    }

    @Override
    public void removed() {
        if (ambient != null) {
            minecraft.getSoundManager().stop(ambient);
            ambient = null;
        }
    }

    private int[] rect(int i) {
        int x = width / 2 - 100;
        int y = height / 4 + 48;
        if (i < 4) {
            return new int[]{x, y + 24 * i, 200, 20};
        }
        return new int[]{i == 4 ? x : x + 102, y + 104, 98, 20};
    }

    private static boolean in(int[] r, double mx, double my) {
        return mx >= r[0] && mx < r[0] + r[2] && my >= r[1] && my < r[1] + r[3];
    }

    private String garble(String s) {
        char[] c = s.toCharArray();
        String junk = "#?%&$@!01\u2588\u2593\u2592";
        for (int k = 0; k < c.length / 3 + 1; k++) {
            c[rnd.nextInt(c.length)] = junk.charAt(rnd.nextInt(junk.length()));
        }
        return new String(c);
    }

    @Override
    public void render(GuiGraphics g, int mx, int my, float partialTick) {
        g.fillGradient(0, 0, width, height, 0xFF0C0012, 0xFF1D0033);
        Random r = new Random(7 + ticks / 40);
        for (int x = 0; x < width; x += 16) {
            for (int y = 0; y < height; y += 16) {
                int v = r.nextInt(100);
                if (v < 3) {
                    ClientFx.missing(g, x, y, 8);
                } else if (v < 30) {
                    g.fill(x, y, x + 16, y + 16, r.nextInt(3) == 0 ? 0xFF2A0040 : 0xFF07000B);
                }
            }
        }
        ClientFx.bars(g, width, height, ticks, ticks % 61 < 6 ? 16 : 4);
        drawLogo(g);
        g.drawCenteredString(font, "java.lang.Error: title not found", width / 2, 80, 0xFF9B3FB0);
        g.pose().pushPose();
        g.pose().translate(width / 2.0F + 90, 68.0F, 0);
        g.pose().mulPose(com.mojang.math.Axis.ZP.rotationDegrees(-20.0F));
        g.drawCenteredString(font, SPLASH[splash], 0, 0, 0xFFFF55FF);
        g.pose().popPose();
        for (int i = 0; i < LABELS.length; i++) {
            button(g, i, mx, my);
        }
        g.drawString(font, "Minecraft ?.??.?/eli (Modded)", 2, height - 10, 0xFFB070C0);
        String right = "DO NOT LOOK AWAY";
        g.drawString(font, ticks % 71 < 5 ? garble(right) : right, width - font.width(right) - 2, height - 10, 0xFFB070C0);
        if (DesktopFx.wallpaperChanged()) {
            int[] b = restoreRect();
            boolean hover = popup < 0 && in(b, mx, my);
            g.fill(b[0], b[1], b[0] + b[2], b[1] + b[3], hover ? 0xFFFF55FF : 0xFF000000);
            g.fill(b[0] + 1, b[1] + 1, b[0] + b[2] - 1, b[1] + b[3] - 1, hover ? 0xFF4A0660 : 0xFF23002F);
            g.drawCenteredString(font, "Restore my wallpaper", b[0] + b[2] / 2, b[1] + 4, 0xFFE0D0E8);
        }
        if (popup >= 0) {
            popup(g);
        }
    }

    private void drawLogo(GuiGraphics g) {
        int x = width / 2 - 128;
        int jitter = ticks % 37 < 4 ? rnd.nextInt(11) - 5 : 0;
        g.setColor(0.0F, 0.9F, 1.0F, 1.0F);
        g.blit(LOGO, x - 3, 30, 0.0F, 0.0F, 256, 44, 256, 64);
        g.setColor(0.62F, 0.1F, 0.95F, 1.0F);
        for (int s = 0; s < 44; s += 4) {
            int off = jitter + (rnd.nextInt(60) == 0 ? rnd.nextInt(17) - 8 : 0);
            g.blit(LOGO, x + off + 2, 30 + s, 0.0F, (float) s, 256, 4, 256, 64);
        }
        g.setColor(1.0F, 1.0F, 1.0F, 1.0F);
    }

    private void button(GuiGraphics g, int i, int mx, int my) {
        int[] b = rect(i);
        boolean hover = popup < 0 && in(b, mx, my);
        int jx = hover ? rnd.nextInt(3) - 1 : (ticks / 4 % 53 == i * 7 ? 6 : 0);
        int x = b[0] + jx;
        g.fill(x, b[1], x + b[2], b[1] + b[3], hover ? 0xFFFF55FF : 0xFF000000);
        g.fill(x + 1, b[1] + 1, x + b[2] - 1, b[1] + b[3] - 1, hover ? 0xFF4A0660 : 0xFF23002F);
        g.fill(x + 1, b[1] + b[3] - 4, x + b[2] - 1, b[1] + b[3] - 1, 0x55000000);
        ClientFx.missing(g, x + b[2] - 7, b[1] + 1, 3);
        String label = (ticks % 97 < 4 && i > 0) ? garble(LABELS[i]) : LABELS[i];
        g.drawCenteredString(font, label, x + b[2] / 2, b[1] + 6, i == 1 || i == 2 ? 0xFFC0A0C8 : 0xFFFFFFFF);
    }

    private void popup(GuiGraphics g) {
        int w = 300, h = 80, x = width / 2 - w / 2, y = height / 2 - h / 2;
        g.fill(0, 0, width, height, 0xA0000000);
        g.fill(x, y, x + w, y + h, 0xFF17001F);
        g.renderOutline(x, y, w, h, 0xFFFF00E0);
        g.drawCenteredString(font, font.plainSubstrByWidth(POPUPS[popup], w - 10), width / 2, y + 18, 0xFFFF5555);
        g.drawCenteredString(font, "The connection to the outside world is lost.", width / 2, y + 36, 0xFFE0E0E0);
        g.drawCenteredString(font, "[ click to close ]", width / 2, y + 60, 0xFF888888);
    }

    @Override
    public boolean mouseClicked(double mx, double my, int button) {
        if (popup >= 0) {
            popup = -1;
            ClientFx.sound("menu.click", 1.0F);
            return true;
        }
        if (DesktopFx.wallpaperChanged() && in(restoreRect(), mx, my)) {
            ClientFx.sound("menu.click", 1.0F);
            DesktopFx.restoreWallpaper();
            return true;
        }
        for (int i = 0; i < LABELS.length; i++) {
            if (!in(rect(i), mx, my)) {
                continue;
            }
            ClientFx.sound("menu.click", 0.9F + rnd.nextFloat() * 0.2F);
            switch (i) {
                case 0 -> minecraft.setScreen(new SelectWorldScreen(this));
                case 1 -> popup = 0;
                case 2 -> popup = 1;
                case 3 -> minecraft.setScreen(new ModListScreen(this));
                case 4 -> minecraft.setScreen(new OptionsScreen(this, minecraft.options));
                default -> minecraft.stop();
            }
            return true;
        }
        return false;
    }
}
