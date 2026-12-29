package pl.nameless.horror.client;

import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.components.Button;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.client.gui.screens.TitleScreen;
import net.minecraft.network.chat.Component;
import net.minecraft.util.FormattedCharSequence;

/** The disclaimer, before the first main menu: this mod plays a virus. May the horror leave the game window? */
public class ConsentScreen extends Screen {
    private static final String[] TEXT = {
            "!This mod IMITATES A VIRUS. It is NOT a real virus.",
            "It is a horror game. While you play, it can:",
            "",
            "- show fake system error windows on your computer",
            "- shake the Minecraft window and make it fly around",
            "- minimize the game and play a slideshow of errors on your desktop",
            "- change your desktop wallpaper to a broken one (Windows)",
            "- show a FAKE blue screen that looks like a real crash",
            "  (it goes away by itself after a few seconds, Esc closes it)",
            "- close the game on purpose and break the main menu",
            "",
            "It never deletes, steals or sends your files.",
            "Your wallpaper comes back at the end of the story, or with a button in the menu.",
            "?Jumpscares, loud sounds and flashing images."};

    public ConsentScreen() {
        super(Component.literal("Nameless"));
    }

    @Override
    protected void init() {
        int w = Math.min(150, width / 2 - 10);
        int y = height - 34;
        addRenderableWidget(Button.builder(Component.literal("I understand - allow all"), b -> done(true))
                .bounds(width / 2 - w - 4, y, w, 20).build());
        addRenderableWidget(Button.builder(Component.literal("Only inside Minecraft"), b -> done(false))
                .bounds(width / 2 + 4, y, w, 20).build());
    }

    private void done(boolean all) {
        DesktopFx.choose(all);
        minecraft.setScreen(new TitleScreen());
    }

    @Override
    public boolean shouldCloseOnEsc() {
        return false;
    }

    @Override
    public void render(GuiGraphics g, int mx, int my, float partialTick) {
        g.fillGradient(0, 0, width, height, 0xFF0C0012, 0xFF1D0033);
        ClientFx.missing(g, 6, 6, 6);
        ClientFx.missing(g, width - 18, 6, 6);
        g.pose().pushPose();
        g.pose().translate(width / 2.0F, 14.0F, 0.0F);
        g.pose().scale(2.0F, 2.0F, 1.0F);
        g.drawCenteredString(font, "DISCLAIMER", 0, 0, 0xFFFF55FF);
        g.pose().popPose();
        g.drawCenteredString(font, "NAMELESS - horror mod", width / 2, 34, 0xFF9B7BB0);
        int need = 0;
        for (String line : TEXT) {
            need += line.isEmpty() ? 5 : 10 * font.split(Component.literal(line), width - 16).size();
        }
        int top = Math.max(46, Math.min(height / 2 - 80, height - 38 - need));
        float k = need > height - 38 - top ? Math.max(0.55F, (height - 38 - top) / (float) need) : 1.0F;
        g.pose().pushPose();
        g.pose().translate(width / 2.0F, top, 0.0F);
        g.pose().scale(k, k, 1.0F);                      // small windows: the whole warning still fits
        int y = 0;
        for (String line : TEXT) {
            // "!" = the important line (red), "?" = the warning (orange)
            int color = line.startsWith("!") ? 0xFFFF4A4A : line.startsWith("?") ? 0xFFFFB060 : 0xFFE0D0E8;
            String text = line.startsWith("!") || line.startsWith("?") ? line.substring(1) : line;
            if (text.isEmpty()) {
                y += 5;
                continue;
            }
            for (FormattedCharSequence part : font.split(Component.literal(text), (int) ((width - 16) / k))) {
                g.drawCenteredString(font, part, 0, y, color);
                y += 10;
            }
        }
        g.pose().popPose();
        super.render(g, mx, my, partialTick);
    }
}
