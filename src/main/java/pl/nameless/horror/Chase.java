package pl.nameless.horror;

/**
 * Finds the way to the player through the corridors: a breadth first search over the cells a body fits in, then the
 * furthest point of that way which can be reached in a straight line. Plain Java with no game classes, so it can be
 * tested on its own. Only used from the server thread.
 */
public final class Chase {
    public interface Grid {
        /** Nothing in this block stops a body. */
        boolean open(int x, int y, int z);

        /** A body can stand on this block (fences and walls do not count). */
        boolean floor(int x, int y, int z);
    }

    private static final int RANGE = 72, RISE = 6, SIDE = 2 * RANGE + 1, DEEP = 2 * RISE + 1;
    private static final int[][] DIRS = {{1, 0}, {-1, 0}, {0, 1}, {0, -1}, {1, 1}, {1, -1}, {-1, 1}, {-1, -1}};
    private static final int[] SEEN = new int[SIDE * SIDE * DEEP];
    private static final int[] FROM = new int[SIDE * SIDE * DEEP];
    private static final int[] QUEUE = new int[SIDE * SIDE * DEEP];
    private static final int[] PATH = new int[SIDE * SIDE * DEEP];
    private static int round;

    /** Where to head this tick as {x, y, z, blocks still to go}; null when no step brings the body closer. */
    public static double[] next(Grid g, double sx, double sy, double sz, double tx, double ty, double tz) {
        int[] start = standNear(g, floor(sx), floor(sy + 0.2), floor(sz), sx, sz);
        if (start == null) {
            return null;
        }
        int ox = start[0] - RANGE, oy = start[1] - RISE, oz = start[2] - RANGE;
        int targetY = floor(ty + 0.2);
        round++;
        int s = index(RANGE, RISE, RANGE);
        SEEN[s] = round;
        FROM[s] = -1;
        QUEUE[0] = s;
        int head = 0, tail = 1, best = s;
        double bestScore = Double.MAX_VALUE;
        boolean reached = false;
        while (head < tail) {
            int cell = QUEUE[head++];
            int cx = cell % SIDE, cz = cell / SIDE % SIDE, cy = cell / (SIDE * SIDE);
            int x = ox + cx, y = oy + cy, z = oz + cz;
            double ex = x + 0.5 - tx, ez = z + 0.5 - tz;
            if (ex * ex + ez * ez < 0.81 && Math.abs(y - targetY) <= 1) {
                best = cell;
                reached = true;
                break;
            }
            double score = ex * ex + ez * ez + 4.0 * (y - targetY) * (y - targetY);
            if (score < bestScore) {
                bestScore = score;
                best = cell;
            }
            for (int[] d : DIRS) {
                int nx = cx + d[0], nz = cz + d[1];
                if (nx < 0 || nz < 0 || nx >= SIDE || nz >= SIDE) {
                    continue;
                }
                int rise = step(g, x, y, z, d[0], d[1]);
                int ny = cy + rise;
                if (rise == NONE || ny < 0 || ny >= DEEP) {
                    continue;
                }
                int n = index(nx, ny, nz);
                if (SEEN[n] != round) {
                    SEEN[n] = round;
                    FROM[n] = cell;
                    QUEUE[tail++] = n;
                }
            }
        }
        int length = 0;
        for (int cell = best; cell >= 0; cell = FROM[cell]) {
            PATH[length++] = cell;                       // goal first, start last
        }
        if (length == 1) {
            return reached ? new double[]{tx, start[1], tz, 0} : null;
        }
        // the furthest of the next cells that can be walked to directly (all on the same level)
        for (int i = Math.min(length - 1, 10); i >= 1; i--) {
            int cell = PATH[length - 1 - i];
            double px = ox + cell % SIDE + 0.5, pz = oz + cell / SIDE % SIDE + 0.5;
            int py = oy + cell / (SIDE * SIDE);
            if (py != start[1] || !level(length, i, start[1], oy)) {
                continue;
            }
            if (reached && i == length - 1 && straight(g, sx, sz, tx, tz, py)) {
                return new double[]{tx, py, tz, length - 1};
            }
            if (straight(g, sx, sz, px, pz, py)) {
                return new double[]{px, py, pz, length - 1};
            }
        }
        int cell = PATH[length - 2];
        return new double[]{ox + cell % SIDE + 0.5, oy + cell / (SIDE * SIDE), oz + cell / SIDE % SIDE + 0.5,
                length - 1};
    }

    /** One move of at most {@code speed} blocks towards a point given by {@link #next}: the new {x, y, z}. */
    public static double[] advance(Grid g, double x, double y, double z, double[] to, double speed) {
        double dx = to[0] - x, dz = to[2] - z, d = Math.sqrt(dx * dx + dz * dz);
        double k = d > speed ? speed / d : 1.0;
        double nx = x + dx * k, nz = z + dz * k, ny = to[1];
        // a step up happens at once, a step down only when the body is past the edge
        if (ny < y - 0.01 && !g.open(floor(nx), floor(ny + 0.2), floor(nz))) {
            ny = y;
        }
        return new double[]{nx, ny, nz};
    }

    private static boolean level(int length, int upTo, int y, int oy) {
        for (int i = 1; i <= upTo; i++) {
            if (oy + PATH[length - 1 - i] / (SIDE * SIDE) != y) {
                return false;
            }
        }
        return true;
    }

    /** True when a body (0.6 wide) can slide from one point to the other without touching anything. */
    private static boolean straight(Grid g, double ax, double az, double bx, double bz, int y) {
        double dx = bx - ax, dz = bz - az;
        int steps = (int) Math.ceil(Math.sqrt(dx * dx + dz * dz) / 0.15);
        for (int k = 1; k <= steps; k++) {
            double x = ax + dx * k / steps, z = az + dz * k / steps;
            if (!stand(g, floor(x - 0.3), y, floor(z - 0.3)) || !stand(g, floor(x + 0.3), y, floor(z - 0.3))
                    || !stand(g, floor(x - 0.3), y, floor(z + 0.3)) || !stand(g, floor(x + 0.3), y, floor(z + 0.3))) {
                return false;
            }
        }
        return true;
    }

    private static final int NONE = 100;

    /** Height change of one step in a direction (0, 1 up or -1 down), or NONE. */
    private static int step(Grid g, int x, int y, int z, int dx, int dz) {
        if (dx != 0 && dz != 0) {                        // no cutting across corners
            return stand(g, x + dx, y, z + dz) && stand(g, x + dx, y, z) && stand(g, x, y, z + dz) ? 0 : NONE;
        }
        if (stand(g, x + dx, y, z + dz)) {
            return 0;
        }
        if (g.open(x, y + 2, z) && stand(g, x + dx, y + 1, z + dz)) {
            return 1;
        }
        if (g.open(x + dx, y + 1, z + dz) && stand(g, x + dx, y - 1, z + dz)) {
            return -1;
        }
        return NONE;
    }

    private static boolean stand(Grid g, int x, int y, int z) {
        return g.open(x, y, z) && g.open(x, y + 1, z) && g.floor(x, y - 1, z);
    }

    /** The cell the body is in, or the closest one around it that it fits in. */
    private static int[] standNear(Grid g, int x, int y, int z, double sx, double sz) {
        for (int dy : new int[]{0, -1, 1}) {
            if (stand(g, x, y + dy, z)) {
                return new int[]{x, y + dy, z};
            }
        }
        int[] best = null;
        double nearest = Double.MAX_VALUE;
        for (int dy : new int[]{0, -1, 1}) {
            for (int[] d : DIRS) {
                double ex = x + d[0] + 0.5 - sx, ez = z + d[1] + 0.5 - sz;
                if (ex * ex + ez * ez < nearest && stand(g, x + d[0], y + dy, z + d[1])) {
                    nearest = ex * ex + ez * ez;
                    best = new int[]{x + d[0], y + dy, z + d[1]};
                }
            }
        }
        return best;
    }

    private static int index(int x, int y, int z) {
        return (y * SIDE + z) * SIDE + x;
    }

    private static int floor(double v) {
        return (int) Math.floor(v);
    }
}
