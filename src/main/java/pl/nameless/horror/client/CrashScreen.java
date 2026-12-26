package pl.nameless.horror.client;

import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.network.chat.Component;

import java.util.Random;

/** A fake crash in the middle of the game. It closes by itself after a few seconds. */
public class CrashScreen extends Screen {
    private static final String[] TRACE = {
            "java.lang.NullPointerException: Cannot invoke \"Player.getName()\" because \"eli\" is null",
            "  at net.minecraft.world.entity.Missing.tick(Missing.java:13)",
            "  at net.minecraft.server.level.ServerLevel.tickNonPassenger(ServerLevel.java:693)",
            "  at net.minecraft.world.level.Level.guardEntityTick(Level.java:456)",
            "  at eli.remember(eli.java:0)",
            "  at net.minecraft.server.MinecraftServer.tickChildren(MinecraftServer.java:872)",
            "  at it.grins.Behind.you(Behind.java:666)",
            "  ... 13 more"};
    private final Random rnd = new Random();
    private final boolean closes;
    private final String comment, description;
    private int left, age;

    public CrashScreen(int ticks, boolean closes) {
        this(ticks, closes, "// Why did you look away?", "Description: Ticking entity ELI");
    }

    public CrashScreen(int ticks, boolean closes, String comment, String description) {
        super(Component.literal("Crash"));
        left = ticks;
        this.closes = closes;
        this.comment = comment;
        this.description = description;
    }

    @Override
    protected void init() {
        ClientFx.sound("glitch.error", 0.7F);
    }

    @Override
    public boolean shouldCloseOnEsc() {
        return false;
    }

    @Override
    public void tick() {
        age++;
        if (--left <= 0) {
            if (closes) {
                // a clean shutdown (like closing the window): the world is saved normally
                DesktopFx.stopShake();
                minecraft.stop();
                return;
            }
            ClientFx.startGlitch(25);
            ClientFx.sound("glitch.burst", 1.0F);
            minecraft.setScreen(null);
        }
    }

    @Override
    public void render(GuiGraphics g, int mx, int my, float partialTick) {
        g.fill(0, 0, width, height, 0xFF000000);
        int x = Math.max(10, width / 2 - 200);
        int y = Math.max(10, height / 2 - 90);
        int shake = left < 15 ? rnd.nextInt(7) - 3 : 0;
        x += shake;
        g.drawString(font, "---- Minecraft Crash Report ----", x, y, 0xFFFFFFFF, false);
        g.drawString(font, comment, x, y + 12, 0xFF888888, false);
        g.drawString(font, description, x, y + 30, 0xFFFFFFFF, false);
        int shown = Math.min(TRACE.length, 1 + age / 3);
        for (int i = 0; i < shown; i++) {
            g.drawString(font, font.plainSubstrByWidth(TRACE[i], width - x - 6), x, y + 48 + i * 11,
                    i == 0 ? 0xFFFF5555 : 0xFFAAAAAA, false);
        }
        g.drawString(font, "#@!? Exit code: -1", x, y + 48 + TRACE.length * 11 + 8, 0xFFFF55FF, false);
        if (age % 23 < 4 || left < 15) {
            ClientFx.bars(g, width, height, age, 20);
        }
    }
}
