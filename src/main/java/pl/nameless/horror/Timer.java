package pl.nameless.horror;

import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;
import net.minecraftforge.event.TickEvent;

/** Sends the countdown of the search (scores #tshow / #tleft of the datapack) to the players once per second. */
public final class Timer {
    private static int ticks;
    private static int last = -1;

    public static void tick(TickEvent.ServerTickEvent e) {
        if (e.phase != TickEvent.Phase.END || ++ticks % 10 != 0) {
            return;
        }
        MinecraftServer s = e.getServer();
        int value = Story.score(s, "#tshow", "bz.var") == 1
                ? Math.max(1, (Story.score(s, "#tleft", "bz.var") + 19) / 20) : 0;
        if (value == 0 && last == 0) {
            return;
        }
        last = value;
        for (ServerPlayer p : s.getPlayerList().getPlayers()) {
            Net.send(p, new Net.Fx("timer", value));
        }
    }
}
