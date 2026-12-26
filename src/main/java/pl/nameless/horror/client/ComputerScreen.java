package pl.nameless.horror.client;

import com.mojang.math.Axis;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.network.chat.Component;
import net.minecraft.world.entity.player.Inventory;
import org.lwjgl.glfw.GLFW;
import pl.nameless.horror.Net;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Deque;
import java.util.List;
import java.util.Locale;
import java.util.Random;

/** The simulated desktop computer: icons, windows, taskbar, a terminal (LANTERN), a browser and files. */
public class ComputerScreen extends Screen {
    private static final int GREEN = 0xFF55FF55, RED = 0xFFFF5555, PURPLE = 0xFFFF55FF, GRAY = 0xFFAAAAAA;
    private static final String[][] LOGS = {
            {"--- DISC 1 / eli_mercer ---",
                    "Day 1. New world. The seed looks normal.",
                    "Day 3. Old ruins. Journals signed Edmund Crowe.",
                    "Day 5. Someone knocks at night. Three times.",
                    "Day 6. A man stood at the tree line. He waved. He looked like me."},
            {"--- DISC 2 ---",
                    "I did what Edmund could not. I said the name.",
                    "THE END, the screen said. It was not the end.",
                    "The menu turned purple. My world would not close.",
                    "If you meet a man made of missing squares: that is me.",
                    "I am sorry if I hit you."},
            {"--- DISC 3 ---",
                    "It is not me doing this. Something wears the error.",
                    "It grins. It lives behind the game, in the lost files.",
                    "These three discs hold what is left of me.",
                    "Run: admin:discOpen. Kill the grin. Please.",
                    "And remember my name. ELI."}};

    private static boolean booted;
    /** Winning the minigame once leaves a note from Eli in C:\eli. */
    private static boolean solved;

    private static final int MW = 8, MINE_COUNT = 10;
    private final boolean[] bomb = new boolean[MW * MW];
    private final int[] cell = new int[MW * MW];   // 0 hidden, 1 open, 2 flag
    private boolean placed, lost, won;
    private String captcha;
    private long captchaSeed;
    private int button;

    private enum App {
        TERMINAL("LANTERN"), BROWSER("Browser"), FILES("My Computer"), NOTES("Notes"), VIEWER("Viewer"), BIN("Recycle Bin"), MINES("Mines");
        final String title;

        App(String t) {
            title = t;
        }
    }

    private static final class Win {
        final App app;
        int x, y, w, h;

        Win(App app, int x, int y, int w, int h) {
            this.app = app;
            this.x = x;
            this.y = y;
            this.w = w;
            this.h = h;
        }
    }

    private record Hit(int x, int y, int w, int h, Runnable run) { }

    private record Line(String s, int color) { }

    private record Text(String s, String link, int color) { }

    private final int chapter;
    private final int[] coords;
    private final Random rnd = new Random();
    private final List<Win> wins = new ArrayList<>();
    private final List<Hit> hits = new ArrayList<>();
    private final List<Line> term = new ArrayList<>();
    private final StringBuilder input = new StringBuilder();
    private final List<String> history = new ArrayList<>();
    private final Deque<Runnable> queue = new ArrayDeque<>();
    private final Deque<String> back = new ArrayDeque<>();
    private int histPos, age, boot, closeIn = -1;
    private boolean startMenu, menuWasOpen, sending;
    private Win drag;
    private double dragX, dragY, lastX, lastY;
    private String page = "home", dir = "", viewName = "", viewText = "", binMsg = "";

    public ComputerScreen(int chapter, int disks, int[] coords) {
        super(Component.literal("Computer"));
        this.chapter = chapter;
        this.coords = coords;
        boot = booted ? 12 : 50;
        booted = true;
        print("LANTERN 1.3  -  lights the way back", PURPLE);
        print("Type 'help' for commands.", GRAY);
    }

    @Override
    public boolean isPauseScreen() {
        return false;
    }

    private String user() {
        return minecraft.getUser().getName();
    }

    private int disks() {
        if (minecraft.player == null) {
            return 0;
        }
        Inventory inv = minecraft.player.getInventory();
        int mask = 0;
        for (int i = 0; i < inv.getContainerSize(); i++) {
            var s = inv.getItem(i);
            int n = s.hasTag() ? s.getTag().getInt("nameless_disk") : 0;
            if (n >= 1 && n <= 3) {
                mask |= 1 << (n - 1);
            }
        }
        return mask;
    }

    private boolean has(int n) {
        return (disks() & (1 << (n - 1))) != 0;
    }

    private boolean infected() {
        return chapter == 12 || chapter == 13;
    }

    // ------------------------------------------------------------------ logic
    @Override
    public void tick() {
        age++;
        if (boot > 0 && --boot == 0) {
            ClientFx.sound("pc.boot", 1.0F);
        }
        if (!queue.isEmpty() && age % 6 == 0) {
            queue.poll().run();
        }
        if (closeIn > 0 && --closeIn == 0) {
            minecraft.setScreen(null);
            ClientFx.startGlitch(50);
        }
    }

    public void reply(int code, int mask) {
        sending = false;
        switch (code) {
            case 0 -> {
                print("ACCESS GRANTED.", RED);
                print("DO NOT LOOK AWAY.", PURPLE);
                ClientFx.sound("glitch.error", 0.8F);
                closeIn = 40;
            }
            case 1 -> print("ACCESS DENIED: discs missing.", RED);
            case 2 -> print("The discs only answer in your own world.", RED);
            case 3 -> print("The discs are already open. Finish it.", RED);
            default -> print("There is nothing to open.", GRAY);
        }
    }

    private void print(String s, int color) {
        term.add(new Line(s, color));
        while (term.size() > 120) {
            term.remove(0);
        }
    }

    private void later(String s, int color) {
        queue.add(() -> print(s, color));
    }

    private void exec(String raw) {
        String c = raw.trim();
        print("C:\\Users\\" + user() + "> " + c, GREEN);
        if (c.isEmpty()) {
            return;
        }
        history.add(c);
        histPos = history.size();
        if (sending) {
            print("Please wait...", GRAY);
            return;
        }
        if (captcha != null && !c.equalsIgnoreCase("exit") && !c.equalsIgnoreCase("cls")) {
            if (c.equalsIgnoreCase(captcha)) {
                captcha = null;
                print("Code accepted. You are still you.", GREEN);
                readDiscs();
            } else {
                ClientFx.sound("pc.error", 1.0F);
                print("WRONG. It is getting closer.", RED);
                newCaptcha();
            }
            return;
        }
        captcha = null;
        String k = c.toLowerCase(Locale.ROOT).replace("disk", "").replaceAll("\\s+", " ");
        switch (k) {
            case "help" -> {
                print("help, status, dir, read <1-3>, scan, whoami, cls, exit", GREEN);
                print("Admin commands start with 'admin:'", GRAY);
            }
            case "status" -> status();
            case "dir", "ls" -> {
                print(" Volume in drive D is ELI", GREEN);
                for (int n = 1; n <= 3; n++) {
                    print(has(n) ? "  DISC" + n + ".LOG" : "  <disc " + n + " missing>", has(n) ? GREEN : GRAY);
                }
            }
            case "read 1", "read1" -> read(1);
            case "read 2", "read2" -> read(2);
            case "read 3", "read3" -> read(3);
            case "read" -> print("Usage: read 1, read 2, read 3", GRAY);
            case "scan" -> {
                print("Scanning for lost players...", GREEN);
                later("  1 found: eli  (status: missing)", GREEN);
                later("  distance: 3 blocks. behind you.", PURPLE);
                queue.add(() -> ClientFx.sound("glitch.burst", 0.6F));
            }
            case "whoami" -> {
                print(user(), GREEN);
                later("...no. you are eli.", PURPLE);
                later("No. Eli is missing.", RED);
            }
            case "cls" -> term.clear();
            case "exit" -> wins.removeIf(w -> w.app == App.TERMINAL);
            case "admin", "admin:" -> print("Usage: admin:discOpen", GRAY);
            case "admin:discopen" -> discOpen();
            default -> {
                ClientFx.sound("pc.error", 1.0F);
                print("'" + c + "' is not recognized as a command.", GRAY);
            }
        }
    }

    private void status() {
        for (int n = 1; n <= 3; n++) {
            print("DISC " + n + ": " + (has(n) ? "FOUND" : "missing"), has(n) ? GREEN : RED);
        }
        if (chapter >= 14) {
            print("eli.player: restored. Thank you.", PURPLE);
        } else {
            print(disks() == 7 ? "All discs ready. Run admin:discOpen" : "Find all three discs.", GRAY);
        }
    }

    private void read(int n) {
        if (!has(n)) {
            print("Disc " + n + " is not inserted.", RED);
            return;
        }
        for (String s : LOGS[n - 1]) {
            later(s, GREEN);
        }
    }

    private void discOpen() {
        if (chapter >= 14) {
            print("eli.player is already restored. Thank you.", PURPLE);
            return;
        }
        if (disks() != 7) {
            ClientFx.sound("pc.error", 0.8F);
            print("ACCESS DENIED. The command needs all three discs:", RED);
            status();
            return;
        }
        newCaptcha();
        print("SECURITY CHECK: prove you are not missing.", PURPLE);
        print("Type the code from the box and press ENTER.", GRAY);
    }

    private void newCaptcha() {
        String abc = "ABCDEFGHJKMNPRSTUVWXYZ23456789";
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < 5; i++) {
            b.append(abc.charAt(rnd.nextInt(abc.length())));
        }
        captcha = b.toString();
        captchaSeed = rnd.nextLong();
    }

    private void readDiscs() {
        sending = true;
        print("LANTERN > reading discs...", GREEN);
        later("  DISC 1 ........ OK", GREEN);
        later("  DISC 2 ........ OK", GREEN);
        later("  DISC 3 ........ OK", GREEN);
        later("  merging eli.player ...", GREEN);
        later("  WARNING: something else is inside.", RED);
        later("  opening...", PURPLE);
        queue.add(() -> Net.CH.sendToServer(new Net.Run("admin:discOpen")));
    }

    private void open(App app) {
        for (Win w : wins) {
            if (w.app == app) {
                front(w);
                return;
            }
        }
        int ww = Math.min(app == App.TERMINAL ? 320 : app == App.MINES ? 130 : 270, x1() - x0() - 60);
        int wh = Math.min(180, taskTop() - y0() - 8);
        int n = wins.size() % 4;
        int x = Math.min(x1() - ww - 2, Math.max(x0() + 58, (width - ww) / 2 + n * 14));
        wins.add(new Win(app, x, y0() + 6 + n * 8, ww, wh));
    }

    private void front(Win w) {
        if (wins.remove(w)) {
            wins.add(w);
        }
    }

    private App top() {
        return wins.isEmpty() ? null : wins.get(wins.size() - 1).app;
    }

    // ------------------------------------------------------------------ input
    @Override
    public boolean mouseClicked(double mx, double my, int button) {
        if (boot > 0) {
            boot = 1;
            return true;
        }
        lastX = mx;
        this.button = button;
        lastY = my;
        menuWasOpen = startMenu;
        startMenu = false;
        for (int i = hits.size() - 1; i >= 0; i--) {
            Hit h = hits.get(i);
            if (mx >= h.x() && mx < h.x() + h.w() && my >= h.y() && my < h.y() + h.h()) {
                ClientFx.sound("pc.click", 1.0F);
                h.run().run();
                return true;
            }
        }
        return super.mouseClicked(mx, my, button);
    }

    @Override
    public boolean mouseDragged(double mx, double my, int button, double dx, double dy) {
        if (drag != null) {
            drag.x = (int) Math.max(x0() - drag.w + 60, Math.min(x1() - 40, mx - dragX));
            drag.y = (int) Math.max(y0(), Math.min(taskTop() - 14, my - dragY));
            return true;
        }
        return false;
    }

    @Override
    public boolean mouseReleased(double mx, double my, int button) {
        drag = null;
        return super.mouseReleased(mx, my, button);
    }

    @Override
    public boolean keyPressed(int key, int scan, int modifiers) {
        if (boot == 0 && top() == App.TERMINAL) {
            if (key == GLFW.GLFW_KEY_ENTER || key == GLFW.GLFW_KEY_KP_ENTER) {
                String s = input.toString();
                input.setLength(0);
                ClientFx.sound("pc.key", 0.8F);
                exec(s);
                return true;
            }
            if (key == GLFW.GLFW_KEY_BACKSPACE) {
                if (input.length() > 0) {
                    input.setLength(input.length() - 1);
                    ClientFx.sound("pc.key", 1.2F);
                }
                return true;
            }
            if (key == GLFW.GLFW_KEY_UP && !history.isEmpty()) {
                histPos = Math.max(0, Math.min(history.size(), histPos) - 1);
                input.setLength(0);
                input.append(history.get(histPos));
                return true;
            }
        }
        return super.keyPressed(key, scan, modifiers);
    }

    @Override
    public boolean charTyped(char c, int modifiers) {
        if (boot == 0 && top() == App.TERMINAL && c >= 32 && c < 127 && input.length() < 60) {
            input.append(c);
            ClientFx.sound("pc.key", 0.9F + rnd.nextFloat() * 0.2F);
            return true;
        }
        return false;
    }

    // ------------------------------------------------------------------ drawing
    private int x0() {
        return 8;
    }

    private int y0() {
        return 8;
    }

    private int x1() {
        return width - 8;
    }

    private int y1() {
        return height - 8;
    }

    private int taskTop() {
        return y1() - 18;
    }

    @Override
    public void render(GuiGraphics g, int mx, int my, float partialTick) {
        g.fill(0, 0, width, height, 0xFF08080A);
        g.fill(3, 3, width - 3, height - 3, 0xFF2D2D33);
        g.fill(x0() - 1, y0() - 1, x1() + 1, y1() + 1, 0xFF000000);
        hits.clear();
        if (boot > 0) {
            boot(g);
            return;
        }
        desktop(g);
        for (Win w : new ArrayList<>(wins)) {
            window(g, w);
        }
        taskbar(g);
        if (startMenu) {
            startMenu(g);
        }
        if (infected() && age % 190 < 7) {
            ClientFx.bars(g, width, height, age, 8);
        }
        if (minecraft.player != null && minecraft.player.hurtTime > 0) {
            g.renderOutline(x0(), y0(), x1() - x0(), y1() - y0(), 0xFFFF0000);
            g.drawCenteredString(font, "SOMETHING IS HITTING YOU  (Esc)", width / 2, y0() + 4, 0xFFFF3030);
        }
        if (closeIn >= 0) {
            ClientFx.bars(g, width, height, age, 40);
        }
    }

    private void boot(GuiGraphics g) {
        g.fill(x0(), y0(), x1(), y1(), 0xFF000000);
        g.drawString(font, "LANTERN BIOS v0.7", x0() + 8, y0() + 8, GRAY, false);
        g.drawString(font, "Memory test ... OK", x0() + 8, y0() + 20, GRAY, false);
        g.drawString(font, "User: " + user() + " (formerly eli)", x0() + 8, y0() + 32, GRAY, false);
        g.drawCenteredString(font, "Starting...", width / 2, height / 2 - 10, 0xFFFFFFFF);
        int w = 120;
        g.renderOutline(width / 2 - w / 2, height / 2 + 4, w, 10, 0xFFFFFFFF);
        int fill = (int) ((w - 4) * Math.max(0, 1 - boot / 50.0F));
        g.fill(width / 2 - w / 2 + 2, height / 2 + 6, width / 2 - w / 2 + 2 + fill, height / 2 + 12, 0xFFF700F2);
    }

    private void desktop(GuiGraphics g) {
        g.fillGradient(x0(), y0(), x1(), taskTop(), infected() ? 0xFF2A1445 : 0xFF1F6A96, 0xFF0B1E35);
        if (infected() && age % 260 > 248) {
            figure(g, x1() - 70, taskTop() - 68, 2);
        }
        String[] names = {"My Computer", "Browser", "LANTERN", "Notes", "Recycle Bin", "Mines"};
        App[] apps = {App.FILES, App.BROWSER, App.TERMINAL, App.NOTES, App.BIN, App.MINES};
        for (int i = 0; i < names.length; i++) {
            int x = x0() + 10;
            int y = y0() + 6 + i * 36;
            if (y + 34 > taskTop()) {
                x += 56;
                y -= 36 * 4;
            }
            App a = apps[i];
            icon(g, a, x + 12, y);
            g.drawCenteredString(font, names[i], x + 20, y + 20, 0xFFFFFFFF);
            hits.add(new Hit(x - 4, y - 2, 50, 32, () -> open(a)));
        }
    }

    private void icon(GuiGraphics g, App a, int x, int y) {
        switch (a) {
            case FILES -> {
                g.fill(x, y + 1, x + 16, y + 13, 0xFFC8C8C8);
                g.fill(x + 2, y + 3, x + 14, y + 11, 0xFF2060C0);
                g.fill(x + 5, y + 13, x + 11, y + 16, 0xFF909090);
            }
            case BROWSER -> {
                g.fill(x + 3, y + 1, x + 13, y + 17, 0xFF2E8BD8);
                g.fill(x + 1, y + 3, x + 15, y + 15, 0xFF2E8BD8);
                g.fill(x + 1, y + 8, x + 15, y + 9, 0xFFBFE6FF);
                g.fill(x + 7, y + 1, x + 9, y + 17, 0xFFBFE6FF);
                g.fill(x + 4, y + 4, x + 6, y + 7, 0xFF5CCB60);
            }
            case TERMINAL -> {
                g.fill(x + 3, y, x + 13, y + 3, 0xFF5A4020);
                g.fill(x + 2, y + 3, x + 14, y + 15, 0xFF3A2A14);
                g.fill(x + 4, y + 5, x + 12, y + 13, 0xFFFFC23A);
                g.fill(x + 6, y + 7, x + 10, y + 11, 0xFFFFF0A0);
                g.fill(x + 1, y + 15, x + 15, y + 17, 0xFF5A4020);
            }
            case MINES -> {
                g.fill(x + 4, y + 5, x + 12, y + 13, 0xFF101010);
                g.fill(x + 7, y + 2, x + 9, y + 16, 0xFF101010);
                g.fill(x + 1, y + 8, x + 15, y + 10, 0xFF101010);
                g.fill(x + 5, y + 6, x + 7, y + 8, 0xFFFFFFFF);
            }
            case NOTES -> {
                g.fill(x + 2, y, x + 14, y + 17, 0xFFF4F4EC);
                for (int i = 0; i < 5; i++) {
                    g.fill(x + 4, y + 3 + i * 3, x + 12, y + 4 + i * 3, 0xFF606080);
                }
            }
            default -> {
                g.fill(x + 2, y + 3, x + 14, y + 5, 0xFFB0B0B8);
                g.fill(x + 3, y + 5, x + 13, y + 17, 0xFF8E8E98);
                g.fill(x + 6, y + 6, x + 7, y + 15, 0xFFD0D0D8);
                g.fill(x + 9, y + 6, x + 10, y + 15, 0xFFD0D0D8);
            }
        }
    }

    /** A tiny picture of the missing man (16 x 32 skin pixels). */
    private void figure(GuiGraphics g, int x, int y, int p) {
        squares(g, x + 4 * p, y, 2, 2, p, 0);
        squares(g, x + 4 * p, y + 8 * p, 2, 3, p, 0);
        squares(g, x, y + 8 * p, 1, 3, p, 1);
        squares(g, x + 12 * p, y + 8 * p, 1, 3, p, 0);
        squares(g, x + 4 * p, y + 20 * p, 2, 3, p, 1);
        g.fill(x + 5 * p, y + 3 * p, x + 7 * p, y + 5 * p, 0xFFFFFFFF);
        g.fill(x + 9 * p, y + 3 * p, x + 11 * p, y + 5 * p, 0xFFFFFFFF);
    }

    private void squares(GuiGraphics g, int x, int y, int nx, int ny, int p, int phase) {
        for (int i = 0; i < nx; i++) {
            for (int j = 0; j < ny; j++) {
                g.fill(x + i * 4 * p, y + j * 4 * p, x + (i + 1) * 4 * p, y + (j + 1) * 4 * p,
                        (i + j + phase) % 2 == 0 ? 0xFFF700F2 : 0xFF000000);
            }
        }
    }

    private void window(GuiGraphics g, Win w) {
        int x = w.x, y = w.y;
        boolean active = wins.get(wins.size() - 1) == w;
        hits.add(new Hit(x, y, w.w, w.h, () -> front(w)));
        g.fill(x - 1, y - 1, x + w.w + 1, y + w.h + 1, 0xFF000000);
        g.fill(x, y, x + w.w, y + w.h, 0xFFD4D0C8);
        g.fill(x + 2, y + 2, x + w.w - 2, y + 14, active ? 0xFF0A246A : 0xFF7A7A7A);
        g.drawString(font, w.app == App.VIEWER ? viewName : w.app.title, x + 5, y + 4, 0xFFFFFFFF, false);
        hits.add(new Hit(x, y, w.w - 14, 14, () -> {
            front(w);
            drag = w;
            dragX = lastX - w.x;
            dragY = lastY - w.y;
        }));
        g.fill(x + w.w - 13, y + 3, x + w.w - 3, y + 13, 0xFFD4D0C8);
        g.drawString(font, "x", x + w.w - 10, y + 3, 0xFF000000, false);
        hits.add(new Hit(x + w.w - 14, y + 2, 12, 12, () -> wins.remove(w)));
        int cx = x + 3, cy = y + 16, cw = w.w - 6, ch = w.h - 19;
        g.enableScissor(cx, cy, cx + cw, cy + ch);
        switch (w.app) {
            case TERMINAL -> terminal(g, cx, cy, cw, ch);
            case BROWSER -> browser(g, cx, cy, cw, ch);
            case FILES -> files(g, cx, cy, cw, ch);
            case NOTES -> notes(g, cx, cy, cw, ch);
            case VIEWER -> viewer(g, cx, cy, cw, ch);
            case BIN -> bin(g, cx, cy, cw, ch);
            case MINES -> mines(g, cx, cy, cw, ch);
        }
        g.disableScissor();
    }

    private void newGame() {
        Arrays.fill(bomb, false);
        Arrays.fill(cell, 0);
        placed = lost = won = false;
    }

    private int around(int i) {
        int n = 0;
        for (int j : neighbours(i)) {
            n += bomb[j] ? 1 : 0;
        }
        return n;
    }

    private List<Integer> neighbours(int i) {
        List<Integer> out = new ArrayList<>();
        int cx = i % MW, cy = i / MW;
        for (int dx = -1; dx <= 1; dx++) {
            for (int dy = -1; dy <= 1; dy++) {
                int nx = cx + dx, ny = cy + dy;
                if ((dx != 0 || dy != 0) && nx >= 0 && ny >= 0 && nx < MW && ny < MW) {
                    out.add(ny * MW + nx);
                }
            }
        }
        return out;
    }

    private void reveal(int i) {
        Deque<Integer> todo = new ArrayDeque<>();
        todo.add(i);
        while (!todo.isEmpty()) {
            int k = todo.pop();
            if (cell[k] != 0 || bomb[k]) {
                continue;
            }
            cell[k] = 1;
            if (around(k) == 0) {
                todo.addAll(neighbours(k));
            }
        }
    }

    private void mineClick(int i, boolean flag) {
        if (lost || won) {
            return;
        }
        if (flag) {
            cell[i] = cell[i] == 0 ? 2 : cell[i] == 2 ? 0 : cell[i];
            return;
        }
        if (cell[i] != 0) {
            return;
        }
        if (!placed) {   // the first square is always safe
            List<Integer> safe = neighbours(i);
            safe.add(i);
            int left = MINE_COUNT;
            while (left > 0) {
                int k = rnd.nextInt(MW * MW);
                if (!bomb[k] && !safe.contains(k)) {
                    bomb[k] = true;
                    left--;
                }
            }
            placed = true;
        }
        if (bomb[i]) {
            lost = true;
            ClientFx.sound("glitch.error", 0.7F);
            return;
        }
        reveal(i);
        int open = 0;
        for (int c : cell) {
            open += c == 1 ? 1 : 0;
        }
        if (open == MW * MW - MINE_COUNT) {
            won = true;
            solved = true;
            ClientFx.sound("pc.click", 0.6F);
        }
    }

    private void mines(GuiGraphics g, int x, int y, int w, int h) {
        g.fill(x, y, x + w, y + h, 0xFFC0C0C0);
        int flags = 0;
        for (int c : cell) {
            flags += c == 2 ? 1 : 0;
        }
        g.drawString(font, "Mines: " + (MINE_COUNT - flags), x + 4, y + 4, 0xFF202020, false);
        g.fill(x + w - 30, y + 2, x + w - 3, y + 13, 0xFFE0E0E0);
        g.drawString(font, "New", x + w - 25, y + 4, 0xFF000000, false);
        hits.add(new Hit(x + w - 30, y + 2, 27, 11, this::newGame));
        int gx = x + (w - MW * 14) / 2, gy = y + 16;
        int[] colors = {0, 0xFF0000FF, 0xFF008000, 0xFFD00000, 0xFF000080, 0xFF800000, 0xFF008080, 0xFF000000, 0xFF606060};
        for (int i = 0; i < MW * MW; i++) {
            int cx = gx + i % MW * 14, cy = gy + i / MW * 14;
            if (cell[i] == 1) {
                g.fill(cx, cy, cx + 14, cy + 14, 0xFF909090);
                g.fill(cx + 1, cy + 1, cx + 13, cy + 13, 0xFFB8B8B8);
                int n = around(i);
                if (n > 0) {
                    g.drawString(font, String.valueOf(n), cx + 4, cy + 3, colors[n], false);
                }
            } else {
                g.fill(cx, cy, cx + 14, cy + 14, 0xFFFFFFFF);
                g.fill(cx + 1, cy + 1, cx + 14, cy + 14, 0xFF808080);
                g.fill(cx + 1, cy + 1, cx + 13, cy + 13, 0xFFC8C8C8);
                if (cell[i] == 2) {
                    g.fill(cx + 4, cy + 3, cx + 10, cy + 7, 0xFFD00000);
                    g.fill(cx + 8, cy + 3, cx + 9, cy + 11, 0xFF000000);
                }
                if (lost && bomb[i]) {
                    g.fill(cx + 4, cy + 4, cx + 10, cy + 10, 0xFF000000);
                    g.fill(cx + 5, cy + 5, cx + 6, cy + 6, 0xFFF700F2);
                }
            }
            int k = i;
            hits.add(new Hit(cx, cy, 14, 14, () -> mineClick(k, button == 1)));
        }
        String msg = lost ? "It was under your feet." : won ? "secret.txt -> C:\\eli" : "Right click: flag";
        g.drawString(font, msg, x + 4, gy + MW * 14 + 3, lost ? 0xFF900000 : 0xFF303030, false);
    }

    private void wrap(String s, int max, int color, List<Line> out) {
        if (s.isEmpty()) {
            out.add(new Line("", color));
            return;
        }
        while (!s.isEmpty()) {
            String part = font.plainSubstrByWidth(s, max);
            if (part.isEmpty()) {
                part = s.substring(0, 1);
            } else if (part.length() < s.length() && part.lastIndexOf(' ') > part.length() / 2) {
                part = part.substring(0, part.lastIndexOf(' ') + 1);
            }
            out.add(new Line(part, color));
            s = s.substring(part.length());
        }
    }

    private void terminal(GuiGraphics g, int x, int y, int w, int h) {
        g.fill(x, y, x + w, y + h, 0xFF050505);
        List<Line> lines = new ArrayList<>();
        for (Line l : term) {
            wrap(l.s(), w - 8, l.color(), lines);
        }
        wrap("C:\\Users\\" + user() + "> " + input + (age / 6 % 2 == 0 ? "_" : ""), w - 8, GREEN, lines);
        int rows = Math.max(1, (h - 4 - (captcha != null ? 36 : 0)) / 10);
        int from = Math.max(0, lines.size() - rows);
        for (int i = from; i < lines.size(); i++) {
            g.drawString(font, lines.get(i).s(), x + 4, y + 3 + (i - from) * 10, lines.get(i).color(), false);
        }
        if (captcha != null) {
            captchaBox(g, x + 4, y + h - 34);
        }
    }

    /** The distorted code: tilted letters over noise. */
    private void captchaBox(GuiGraphics g, int x, int y) {
        Random r = new Random(captchaSeed);
        g.fill(x, y, x + 112, y + 31, 0xFFDAD6C8);
        for (int i = 0; i < 70; i++) {
            int px = x + r.nextInt(108), py = y + r.nextInt(28);
            g.fill(px, py, px + 1 + r.nextInt(3), py + 1 + r.nextInt(2), 0xFF000000 | r.nextInt(0x909090));
        }
        for (int i = 0; i < captcha.length(); i++) {
            g.pose().pushPose();
            g.pose().translate(x + 14 + i * 21 + r.nextInt(5) - 2, y + 15 + r.nextInt(9) - 4, 0);
            g.pose().mulPose(Axis.ZP.rotationDegrees(r.nextInt(50) - 25));
            g.pose().scale(1.6F, 1.6F, 1.0F);
            g.drawString(font, String.valueOf(captcha.charAt(i)), -3, -4, 0xFF000000 | r.nextInt(0x707070), false);
            g.pose().popPose();
        }
        for (int i = 0; i < 3; i++) {
            int y0 = y + 4 + r.nextInt(22), y1 = y + 4 + r.nextInt(22), col = 0xB0000000 | r.nextInt(0x808080);
            for (int k = 0; k < 108; k++) {
                int yy = y0 + (y1 - y0) * k / 108;
                g.fill(x + 2 + k, yy, x + 3 + k, yy + 1, col);
            }
        }
    }

    private void go(String p) {
        back.push(page);
        page = p;
    }

    private List<Text> page(String p) {
        List<Text> t = new ArrayList<>();
        int ink = 0xFF202020, blue = 0xFF1030C0, red = 0xFFA01010;
        switch (p) {
            case "news" -> {
                t.add(new Text("MILLBROOK HERALD", null, red));
                t.add(new Text("Search continues for Eli Mercer, 19.", null, ink));
                t.add(new Text("Eli vanished eleven days ago. His computer was still running.", null, ink));
                t.add(new Text("The screen showed only two words: MISSING TEXTURE.", null, ink));
                t.add(new Text("His mother says he talked about a man waving from the trees.", null, ink));
            }
            case "forum" -> {
                t.add(new Text("Forum > horror > is this a mod?", null, red));
                t.add(new Text("stonebreaker: a purple-black guy stands at the edge of my render distance.", null, ink));
                t.add(new Text("stonebreaker: when I look, he just stares. When I look away, he is gone.", null, ink));
                t.add(new Text("kaj_: same. two white square eyes.", null, ink));
                t.add(new Text("[account removed]: it is me. please", null, 0xFF808080));
            }
            case "wiki" -> {
                t.add(new Text("Missing texture", null, red));
                t.add(new Text("A magenta and black checkerboard shown when the game cannot find a picture.", null, ink));
                t.add(new Text("It is not the fault of the player.", null, ink));
                t.add(new Text("Unless the game cannot find the player.", null, 0xFF800080));
            }
            case "crowe" -> {
                t.add(new Text("Herald archive: the knocking house", null, red));
                t.add(new Text("Cartographer Edmund Crowe wrote of a thing without a name.", null, ink));
                t.add(new Text("'What nobody remembers does not vanish. It waits for a knock.'", null, ink));
            }
            case "eli" -> {
                t.add(new Text("If you are reading this, you remembered me.", null, 0xFF800080));
                t.add(new Text("The grin keeps everything the game loses.", null, ink));
                t.add(new Text("Run admin:discOpen in LANTERN. Bring a shield.", null, ink));
                t.add(new Text("Thank you.", null, ink));
            }
            default -> {
                t.add(new Text("SEEK - find anything", null, red));
                t.add(new Text("> Herald: search for missing player goes on", "news", blue));
                t.add(new Text("> Forum: a purple-black man in my world", "forum", blue));
                t.add(new Text("> Wiki: missing texture", "wiki", blue));
                t.add(new Text("> Herald archive: the knocking house", "crowe", blue));
                if (disks() == 7 || chapter >= 13) {
                    t.add(new Text("> eli (unread)", "eli", 0xFF800080));
                }
            }
        }
        return t;
    }

    private void browser(GuiGraphics g, int x, int y, int w, int h) {
        g.fill(x, y, x + w, y + 14, 0xFFD4D0C8);
        g.fill(x + 2, y + 2, x + 14, y + 12, 0xFFB8B4AC);
        g.drawString(font, "<", x + 5, y + 3, 0xFF000000, false);
        hits.add(new Hit(x + 2, y + 2, 12, 10, () -> page = back.isEmpty() ? "home" : back.pop()));
        g.fill(x + 17, y + 2, x + w - 2, y + 12, 0xFFFFFFFF);
        g.drawString(font, "seek://" + page, x + 20, y + 3, 0xFF404040, false);
        g.fill(x, y + 14, x + w, y + h, 0xFFFAFAF5);
        int cy = y + 18;
        for (Text t : page(page)) {
            List<Line> lines = new ArrayList<>();
            wrap(t.s(), w - 10, t.color(), lines);
            for (Line l : lines) {
                g.drawString(font, l.s(), x + 5, cy, l.color(), false);
                if (t.link() != null) {
                    String to = t.link();
                    g.fill(x + 5, cy + 9, x + 5 + font.width(l.s()), cy + 10, l.color());
                    hits.add(new Hit(x + 5, cy - 1, font.width(l.s()), 11, () -> go(to)));
                }
                cy += 10;
            }
            cy += 4;
        }
    }

    private void entry(GuiGraphics g, int x, int y, int w, String name, boolean folder, Runnable run) {
        g.fill(x + 4, y + 1, x + 12, y + 9, folder ? 0xFFE8C050 : 0xFF6080C0);
        g.drawString(font, name, x + 17, y + 1, 0xFF101010, false);
        hits.add(new Hit(x + 2, y - 1, w - 4, 11, run));
    }

    private void view(String name, String text) {
        viewName = name;
        viewText = text;
        open(App.VIEWER);
    }

    private void files(GuiGraphics g, int x, int y, int w, int h) {
        g.fill(x, y, x + w, y + h, 0xFFFFFFFF);
        g.drawString(font, "Address: " + (dir.isEmpty() ? "My Computer" : dir.replace("/", "\\")), x + 4, y + 3, 0xFF606060, false);
        int row = y + 16;
        if (!dir.isEmpty()) {
            entry(g, x, row, w, "..", true, () -> dir = dir.contains("/") ? dir.substring(0, dir.lastIndexOf('/')) : "");
            row += 12;
        }
        switch (dir) {
            case "" -> {
                entry(g, x, row, w, "C: (System)", true, () -> dir = "C:");
                entry(g, x, row + 12, w, "D: (Disc Drive)", true, () -> dir = "D:");
            }
            case "C:" -> {
                entry(g, x, row, w, "eli", true, () -> dir = "C:/eli");
                entry(g, x, row + 12, w, "system32", true, () -> view("system32", "Access denied by: eli"));
            }
            case "C:/eli" -> {
                entry(g, x, row, w, "diary.txt", false, () -> view("diary.txt",
                        "Day 1: New world. I named my character after me.\nDay 6: Something waves from the trees.\n"
                                + "Day 9: It knocked on my door. Three times.\nDay 11: I am not sure this is my face anymore."));
                entry(g, x, row + 12, w, "photo.png", false, () -> view("photo.png", ""));
                entry(g, x, row + 24, w, "world.dat", false, () -> view("world.dat",
                        "NULL NULL NULL eli eli eli eli ??????\n\u2588\u2593\u2592 missing missing missing\n(corrupted)"));
                if (solved) {
                    entry(g, x, row + 36, w, "secret.txt", false, () -> view("secret.txt",
                            "You played with me.\nNobody has played with me since day 9.\n\n"
                                    + "When the grin jumps, leave the circle.\nWhen the faces come, break them all.\n\n- eli"));
                }
            }
            default -> {
                boolean any = false;
                for (int n = 1; n <= 3; n++) {
                    if (has(n)) {
                        int disc = n;
                        entry(g, x, row, w, "disc" + n + ".log", false,
                                () -> view("disc" + disc + ".log", String.join("\n", LOGS[disc - 1])));
                        row += 12;
                        any = true;
                    }
                }
                if (!any) {
                    g.drawString(font, "No disc in the drive.", x + 6, row + 2, 0xFF808080, false);
                }
            }
        }
    }

    private void viewer(GuiGraphics g, int x, int y, int w, int h) {
        g.fill(x, y, x + w, y + h, 0xFFFFFFFF);
        if (viewName.equals("photo.png")) {
            g.fill(x, y, x + w, y + h, 0xFF141820);
            int p = Math.max(2, (h - 10) / 34);
            figure(g, x + w / 2 - 8 * p, y + 5, p);
            return;
        }
        List<Line> lines = new ArrayList<>();
        for (String s : viewText.split("\n")) {
            wrap(s, w - 10, 0xFF101010, lines);
        }
        for (int i = 0; i < lines.size(); i++) {
            g.drawString(font, lines.get(i).s(), x + 5, y + 4 + i * 10, lines.get(i).color(), false);
        }
    }

    private void notes(GuiGraphics g, int x, int y, int w, int h) {
        g.fill(x, y, x + w, y + h, 0xFFFFFFF0);
        List<Line> lines = new ArrayList<>();
        if (chapter < 12) {
            wrap("Nothing written here yet.", w - 10, 0xFF101010, lines);
        } else {
            wrap("The three notes:", w - 10, 0xFF101010, lines);
            for (int n = 1; n <= 3; n++) {
                wrap("Disc " + n + ":  X " + coords[(n - 1) * 2] + "   Z " + coords[(n - 1) * 2 + 1]
                        + (has(n) ? "   [found]" : ""), w - 10, has(n) ? 0xFF108010 : 0xFF101010, lines);
            }
            wrap("", w - 10, 0xFF101010, lines);
            wrap("When all three discs are with me: LANTERN, admin:discOpen", w - 10, 0xFF800080, lines);
        }
        for (int i = 0; i < lines.size(); i++) {
            g.drawString(font, lines.get(i).s(), x + 5, y + 4 + i * 10, lines.get(i).color(), false);
        }
    }

    private void bin(GuiGraphics g, int x, int y, int w, int h) {
        g.fill(x, y, x + w, y + h, 0xFFFFFFFF);
        entry(g, x, y + 4, w, "eli.player  (deleted 11 days ago)", false, () -> {
            binMsg = "Cannot restore: the file is looking at you.";
            ClientFx.sound("pc.error", 0.7F);
        });
        g.drawString(font, binMsg, x + 6, y + 22, 0xFFA01010, false);
    }

    private void taskbar(GuiGraphics g) {
        int y = taskTop();
        g.fill(x0(), y, x1(), y1(), 0xFFD4D0C8);
        g.fill(x0(), y, x1(), y + 1, 0xFFFFFFFF);
        g.fill(x0() + 2, y + 2, x0() + 44, y1() - 2, startMenu ? 0xFFB0ACA4 : 0xFFC8C4BC);
        g.fill(x0() + 6, y + 6, x0() + 12, y + 12, 0xFFFFC23A);
        g.drawString(font, "Start", x0() + 15, y + 5, 0xFF000000, false);
        hits.add(new Hit(x0() + 2, y + 2, 42, 14, () -> startMenu = !menuWasOpen));
        int x = x0() + 48;
        for (Win w : wins) {
            int bw = Math.min(64, (x1() - x0() - 110) / Math.max(1, wins.size()));
            g.fill(x, y + 2, x + bw - 2, y1() - 2, w.app == top() ? 0xFFB0ACA4 : 0xFFC8C4BC);
            g.drawString(font, font.plainSubstrByWidth(w.app.title, bw - 8), x + 3, y + 5, 0xFF000000, false);
            hits.add(new Hit(x, y + 2, bw - 2, 14, () -> front(w)));
            x += bw;
        }
        String clock = "??:??";
        if (minecraft.level != null) {
            long t = (minecraft.level.getDayTime() + 6000) % 24000;
            clock = String.format("%02d:%02d", t / 1000, (t % 1000) * 60 / 1000);
        }
        if (infected() && age % 150 < 6) {
            clock = "13:13";
        }
        g.drawString(font, clock, x1() - font.width(clock) - 6, y + 5, 0xFF000000, false);
    }

    private void startMenu(GuiGraphics g) {
        String[] names = {"LANTERN", "Browser", "My Computer", "Notes", "Mines", "Shut Down"};
        App[] apps = {App.TERMINAL, App.BROWSER, App.FILES, App.NOTES, App.MINES};
        int h = names.length * 14 + 6;
        int x = x0() + 2, y = taskTop() - h;
        g.fill(x, y, x + 96, y + h, 0xFFD4D0C8);
        g.renderOutline(x, y, 96, h, 0xFF404040);
        for (int i = 0; i < names.length; i++) {
            int yy = y + 3 + i * 14;
            g.drawString(font, names[i], x + 8, yy + 3, 0xFF000000, false);
            int k = i;
            hits.add(new Hit(x, yy, 96, 14, () -> {
                if (k < apps.length) {
                    open(apps[k]);
                } else {
                    minecraft.setScreen(null);
                }
            }));
        }
    }
}
