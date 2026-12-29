package pl.nameless.horror.client;

import com.mojang.blaze3d.platform.NativeImage;
import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.renderer.texture.DynamicTexture;
import net.minecraft.resources.ResourceLocation;
import pl.nameless.horror.NamelessMod;

import javax.imageio.ImageIO;
import javax.sound.sampled.AudioFormat;
import javax.sound.sampled.AudioSystem;
import javax.sound.sampled.Clip;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Random;

/**
 * The end of the desktop show: the picture locks up with a stuck sound, then a FAKE stop screen drawn pixel for pixel
 * inside the game window. It is only a picture (the player agreed to it on the ConsentScreen), Esc closes it.
 */
final class BlueScreen {
    private static final ResourceLocation TEXTURE = new ResourceLocation(NamelessMod.ID, "dynamic/stop_screen");
    private static int shown = Integer.MIN_VALUE, texW, texH;
    private static boolean loaded;

    static void stop(GuiGraphics g, int percent) {
        Minecraft mc = Minecraft.getInstance();
        int w = mc.getWindow().getWidth(), h = mc.getWindow().getHeight();
        try {
            if (w > 0 && h > 0 && (!loaded || shown != percent || texW != w || texH != h)) {
                upload(StopPicture.draw(w, h, percent), percent);
            }
            blit(g);
        } catch (Throwable e) {
            NamelessMod.LOG.warn("Nameless: the stop screen could not be drawn", e);
            g.fill(0, 0, mc.getWindow().getGuiScaledWidth(), mc.getWindow().getGuiScaledHeight(), 0xFF0078D7);
        }
    }

    /** The eaten desktop standing still. False when there is no such picture. */
    static boolean frozen(GuiGraphics g, Path desktop) {
        Minecraft mc = Minecraft.getInstance();
        int w = mc.getWindow().getWidth(), h = mc.getWindow().getHeight();
        try {
            if (!loaded || shown != -1 || texW != w || texH != h) {
                if (desktop == null || w <= 0 || h <= 0) {
                    return false;
                }
                BufferedImage picture;
                try (java.io.InputStream in = Files.newInputStream(desktop)) {
                    picture = ImageIO.read(in);
                }
                if (picture == null) {
                    return false;
                }
                BufferedImage scaled = new BufferedImage(w, h, BufferedImage.TYPE_INT_ARGB);
                Graphics2D p = scaled.createGraphics();
                p.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BILINEAR);
                p.drawImage(picture, 0, 0, w, h, null);
                p.dispose();
                upload(scaled, -1);
            }
            blit(g);
            return true;
        } catch (Throwable e) {
            NamelessMod.LOG.warn("Nameless: no frozen picture", e);
            return false;
        }
    }

    private static void upload(BufferedImage img, int key) {
        texW = img.getWidth();
        texH = img.getHeight();
        int[] argb = img.getRGB(0, 0, texW, texH, null, 0, texW);
        NativeImage n = new NativeImage(texW, texH, false);
        for (int y = 0; y < texH; y++) {
            for (int x = 0; x < texW; x++) {
                int c = argb[y * texW + x];
                n.setPixelRGBA(x, y, 0xFF000000 | (c & 0xFF) << 16 | (c & 0xFF00) | (c >> 16) & 0xFF);
            }
        }
        Minecraft.getInstance().getTextureManager().register(TEXTURE, new DynamicTexture(n));
        shown = key;
        loaded = true;
    }

    /** One picture pixel on one screen pixel, whatever the GUI scale is. */
    private static void blit(GuiGraphics g) {
        float k = (float) (1.0 / Minecraft.getInstance().getWindow().getGuiScale());
        g.pose().pushPose();
        g.pose().scale(k, k, 1.0F);
        g.blit(TEXTURE, 0, 0, 0.0F, 0.0F, texW, texH, texW, texH);
        g.pose().popPose();
    }

    static void release() {
        if (loaded) {
            Minecraft.getInstance().getTextureManager().release(TEXTURE);
            loaded = false;
        }
    }

    /** The stuck sound of a locked up computer: one short piece of noise, over and over. */
    static void buzz(int millis) {
        Thread t = new Thread(() -> {
            try {
                float rate = 44100.0F;
                int length = (int) (rate * 0.047F);
                byte[] data = new byte[length * 2];
                Random r = new Random(13);
                for (int i = 0; i < length; i++) {
                    double time = i / rate;
                    double v = (Math.sin(2 * Math.PI * 170 * time) > 0 ? 0.5 : -0.5)
                            + 0.4 * Math.sin(2 * Math.PI * 523 * time) + 0.3 * (r.nextDouble() * 2 - 1);
                    int sample = (int) (Math.max(-1.0, Math.min(1.0, v * 0.3)) * 30000);
                    data[2 * i] = (byte) sample;
                    data[2 * i + 1] = (byte) (sample >> 8);
                }
                try (Clip clip = AudioSystem.getClip()) {
                    clip.open(new AudioFormat(rate, 16, 1, true, false), data, 0, data.length);
                    clip.loop(Clip.LOOP_CONTINUOUSLY);
                    Thread.sleep(millis);
                    clip.stop();
                }
            } catch (Throwable e) {
                NamelessMod.LOG.warn("Nameless: no stuck sound", e);
            }
        }, "Nameless buzz");
        t.setDaemon(true);
        t.start();
    }
}
