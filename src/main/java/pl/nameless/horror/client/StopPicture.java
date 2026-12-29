package pl.nameless.horror.client;

import java.awt.Color;
import java.awt.Font;
import java.awt.FontMetrics;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Draws the picture of the fake stop screen. Plain Java with no game classes, so it can be checked on its own. */
final class StopPicture {
    private static final Color BLUE = new Color(0x0078D7);
    private static final Map<String, Font> FONTS = new HashMap<>();
    private static final String[] QR = {
            "1111111011010101101111111",
            "1000001011100000101000001",
            "1011101011000010001011101",
            "1011101010010110101011101",
            "1011101000010101101011101",
            "1000001010101010001000001",
            "1111111010101010101111111",
            "0000000001110011000000000",
            "1100111001100010000101111",
            "0001010010010011110011010",
            "1011111111011111100111100",
            "1100010111001000001100110",
            "1010011000011001011001111",
            "1101000110010111110010010",
            "0000001011110101000111100",
            "0011100010111011101110110",
            "1100011110100001111111100",
            "0000000011010010100010000",
            "1111111001011110101010000",
            "1000001011100010100011110",
            "1011101011000000111111101",
            "1011101000110011101100100",
            "1011101000111010111001010",
            "1000001010001010001111110",
            "1111111011011011000000111"};

    static BufferedImage draw(int w, int h, int percent) {
        BufferedImage img = new BufferedImage(w, h, BufferedImage.TYPE_INT_ARGB);
        Graphics2D g = img.createGraphics();
        g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
        g.setRenderingHint(RenderingHints.KEY_FRACTIONALMETRICS, RenderingHints.VALUE_FRACTIONALMETRICS_ON);
        g.setColor(BLUE);
        g.fillRect(0, 0, w, h);
        g.setColor(Color.WHITE);
        double s = Math.min(w / 1920.0, h / 1080.0);
        int x = (int) (w * 0.1);
        int top = (int) ((h - 1080 * s) / 2);

        g.setFont(font("segoeuil.ttf", (float) (200 * s)));
        g.drawString(":(", x, top + (int) (285 * s));

        g.setFont(font("segoeuisl.ttf", (float) (33 * s)));
        int y = top + (int) (400 * s);
        for (String line : wrap(g.getFontMetrics(), "Your PC ran into a problem and needs to restart. We're just "
                + "collecting some error info, and then we'll restart for you.", (int) Math.min(w - 2 * x, 1320 * s))) {
            g.drawString(line, x, y);
            y += (int) (48 * s);
        }
        y += (int) (30 * s);
        g.drawString(percent + "% complete", x, y);

        int module = Math.max(2, (int) Math.round(136 * s / 29));
        int size = 29 * module;
        int qy = y + (int) (48 * s);
        g.fillRect(x, qy, size, size);
        g.setColor(BLUE);
        for (int row = 0; row < QR.length; row++) {
            for (int col = 0; col < QR[row].length(); col++) {
                if (QR[row].charAt(col) == '1') {
                    g.fillRect(x + (col + 2) * module, qy + (row + 2) * module, module, module);
                }
            }
        }
        g.setColor(Color.WHITE);
        g.setFont(font("segoeui.ttf", (float) (19 * s)));
        int tx = x + size + (int) (26 * s);
        g.drawString("For more information about this issue and possible fixes, visit https://www.windows.com/stopcode",
                tx, qy + (int) (18 * s));
        g.drawString("If you call a support person, give them this info:", tx, qy + size - (int) (62 * s));
        g.drawString("Stop code: CRITICAL_PROCESS_DIED", tx, qy + size - (int) (32 * s));
        g.drawString("What failed: nameless.sys", tx, qy + size - (int) (2 * s));
        g.dispose();
        return img;
    }

    private static List<String> wrap(FontMetrics m, String text, int wide) {
        List<String> lines = new ArrayList<>();
        StringBuilder line = new StringBuilder();
        for (String word : text.split(" ")) {
            if (line.length() > 0 && m.stringWidth(line + " " + word) > wide) {
                lines.add(line.toString());
                line.setLength(0);
            }
            if (line.length() > 0) {
                line.append(' ');
            }
            line.append(word);
        }
        lines.add(line.toString());
        return lines;
    }

    /** The real Segoe UI of Windows; any clean font elsewhere. */
    private static Font font(String file, float size) {
        Font base = FONTS.computeIfAbsent(file, name -> {
            try {
                String windows = System.getenv("WINDIR");
                File f = new File(new File(windows == null ? "C:\\Windows" : windows, "Fonts"), name);
                if (f.isFile()) {
                    return Font.createFont(Font.TRUETYPE_FONT, f);
                }
            } catch (Exception e) {
                // the plain font below will do
            }
            return new Font(Font.SANS_SERIF, Font.PLAIN, 1);
        });
        return base.deriveFont(size);
    }
}
