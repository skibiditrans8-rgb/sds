package pl.nameless.horror.client;

import javax.imageio.ImageIO;
import java.awt.Color;
import java.awt.Font;
import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Locale;
import java.util.Random;

/** Draws the frames in which the player's own wallpaper is eaten by errors (only new pictures, nothing is changed). */
final class WallArt {
    private static final Color PINK = new Color(0xF700F2);
    private static final String[] LINES = {"eli is null", "java.lang.NullPointerException", "world.dat is corrupted",
            "do not look away", "missing texture: face.png", "who is behind you?", "Exit code -1", "he remembers you"};

    static void make(Path dir, Path source, int w, int h, int count) throws IOException {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = img.createGraphics();
        BufferedImage base = source != null && Files.exists(source) ? ImageIO.read(source.toFile()) : null;
        if (base != null) {
            g.drawImage(base, 0, 0, w, h, null);
        } else {
            g.setColor(new Color(0x241536));
            g.fillRect(0, 0, w, h);
        }
        Random r = new Random(666);
        int u = Math.max(4, h / 120);
        for (int i = 1; i <= count; i++) {
            double p = i / (double) count;
            slices(g, r, w, h, (int) (4 + 26 * p));
            bites(g, r, w, h, u, p);
            for (int k = 0; k < 1 + i / 2; k++) {
                window(g, r, w, h, u);
            }
            if (i > count / 2) {
                words(g, r, w, h, p);
            }
            ImageIO.write(img, "jpg", dir.resolve("show" + i + ".jpg").toFile());
        }
        g.dispose();
    }

    /** Strips of the picture slide sideways. */
    private static void slices(Graphics2D g, Random r, int w, int h, int n) {
        for (int k = 0; k < n; k++) {
            int y = r.nextInt(h);
            int sh = Math.min(2 + r.nextInt(h / 30 + 1), h - y);
            g.copyArea(0, y, w, sh, r.nextInt(w / 8 + 1) - w / 16, 0);
            if (r.nextInt(4) == 0) {
                g.setColor(r.nextBoolean() ? new Color(0x00E0FF) : PINK);
                g.fillRect(0, y, w, 1 + r.nextInt(3));
            }
        }
    }

    /** Ragged pink and black squares eating the picture, first from the edges, then everywhere. */
    private static void bites(Graphics2D g, Random r, int w, int h, int u, double p) {
        int s = u * 3;
        int n = (int) (55 * p * p) + 6;
        for (int k = 0; k < n; k++) {
            int x = r.nextInt(w);
            int y = r.nextInt(h);
            if (r.nextDouble() > p) {
                if (r.nextBoolean()) {
                    x = r.nextBoolean() ? r.nextInt(w / 8) - s * 3 : w - r.nextInt(w / 8);
                } else {
                    y = r.nextBoolean() ? r.nextInt(h / 8) - s * 3 : h - r.nextInt(h / 8);
                }
            }
            int cells = 2 + r.nextInt(4 + (int) (6 * p));
            for (int a = 0; a < cells; a++) {
                for (int b = 0; b < cells; b++) {
                    if (r.nextInt(4) != 0) {
                        g.setColor(((a + b) & 1) == 0 ? PINK : Color.BLACK);
                        g.fillRect(x + a * s, y + b * s, s, s);
                    }
                }
            }
        }
    }

    private static void window(Graphics2D g, Random r, int w, int h, int u) {
        int bw = u * 48;
        int bh = u * 18;
        int x = r.nextInt(Math.max(1, w - bw));
        int y = r.nextInt(Math.max(1, h - bh));
        g.setColor(Color.BLACK);
        g.fillRect(x + u, y + u, bw, bh);
        g.setColor(new Color(0xEDEDED));
        g.fillRect(x, y, bw, bh);
        g.setColor(new Color(0x6A006A));
        g.fillRect(x, y, bw, u * 3);
        g.setColor(Color.WHITE);
        g.setFont(new Font(Font.SANS_SERIF, Font.BOLD, u * 2));
        g.drawString("eli.exe - Error", x + u, y + u * 9 / 4);
        g.drawString("X", x + bw - u * 2, y + u * 9 / 4);
        g.setColor(new Color(0xD00000));
        g.fillOval(x + u * 2, y + u * 6, u * 5, u * 5);
        g.setColor(Color.WHITE);
        g.setFont(new Font(Font.SANS_SERIF, Font.BOLD, u * 4));
        g.drawString("!", x + u * 4, y + u * 10);
        g.setColor(Color.BLACK);
        g.setFont(new Font(Font.SANS_SERIF, Font.PLAIN, u * 2));
        g.drawString(LINES[r.nextInt(LINES.length)], x + u * 9, y + u * 9);
        g.setColor(new Color(0xBBBBBB));
        g.fillRect(x + bw - u * 12, y + bh - u * 4, u * 9, u * 3);
        g.setColor(Color.BLACK);
        g.drawString("OK", x + bw - u * 9, y + bh - u * 7 / 4);
    }

    private static void words(Graphics2D g, Random r, int w, int h, double p) {
        g.setFont(new Font(Font.MONOSPACED, Font.BOLD, (int) (h / 16 * p) + 12));
        for (int k = 0; k < 4; k++) {
            String s = r.nextBoolean() ? "ERROR" : LINES[r.nextInt(LINES.length)].toUpperCase(Locale.ROOT);
            int x = r.nextInt(w * 2 / 3);
            int y = h / 10 + r.nextInt(h * 8 / 10);
            g.setColor(Color.BLACK);
            g.drawString(s, x + 4, y + 4);
            g.setColor(r.nextBoolean() ? PINK : new Color(0xFF2020));
            g.drawString(s, x, y);
        }
    }
}
