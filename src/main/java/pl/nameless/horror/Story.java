package pl.nameless.horror;

import net.minecraft.ChatFormatting;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.network.chat.Component;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.InteractionResult;
import net.minecraft.world.entity.player.Inventory;
import net.minecraft.world.item.BoatItem;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.Level;
import net.minecraft.world.scores.Objective;
import net.minecraft.world.scores.Scoreboard;
import net.minecraftforge.event.CommandEvent;
import net.minecraftforge.event.entity.player.PlayerInteractEvent;
import net.minecraftforge.fml.loading.FMLPaths;

import java.nio.file.Files;
import java.util.Set;

/** Server side: reads the story scores of the datapack and runs its functions. */
public final class Story {
    static int score(MinecraftServer s, String name, String objective) {
        Scoreboard sb = s.getScoreboard();
        Objective o = sb.getObjective(objective);
        if (o == null || !sb.hasPlayerScore(name, o)) {
            return 0;
        }
        return sb.getOrCreatePlayerScore(name, o).getScore();
    }

    /** After the first boss (until the story is over) there are no cheats: no "Open to LAN", no commands. */
    public static boolean cheatsLocked(MinecraftServer s) {
        if (Files.exists(FMLPaths.CONFIGDIR.get().resolve("nameless_testing.txt"))) {
            return false;                              // switch for testing the mod
        }
        int chapter = score(s, "#chapter", "bz.state");
        return chapter >= 11 && chapter <= 13;
    }

    /** The harmless commands that keep working (/trigger is the help of the mod). */
    private static final Set<String> ALLOWED = Set.of("trigger", "help", "msg", "tell", "w", "me", "teammsg", "tm");
    /** Set while the mod itself runs a command in the name of the player. */
    private static boolean internal;

    static void command(CommandEvent e) {
        CommandSourceStack source = e.getParseResults().getContext().getSource();
        if (internal || !(source.getEntity() instanceof ServerPlayer p) || !cheatsLocked(p.server)) {
            return;
        }
        String line = e.getParseResults().getReader().getString().trim();
        if (line.startsWith("/")) {
            line = line.substring(1);
        }
        if (ALLOWED.contains(line.split(" ", 2)[0])) {
            return;
        }
        e.setCanceled(true);
        Net.send(p, new Net.Fx("lockdown", 0));
    }

    /** No boats in the story places: one would carry the player past everything that has to be walked. */
    static void boat(PlayerInteractEvent.RightClickItem e) {
        if (e.getItemStack().getItem() instanceof BoatItem && !e.getEntity().isCreative()
                && e.getLevel().dimension().location().getNamespace().equals(NamelessMod.ID)) {
            e.setCanceled(true);
            e.setCancellationResult(InteractionResult.FAIL);
            if (e.getLevel().isClientSide) {
                e.getEntity().displayClientMessage(Component.literal("You can not use a boat here.")
                        .withStyle(ChatFormatting.GRAY), true);
            }
        }
    }

    static int disk(ItemStack s) {
        return s.hasTag() ? s.getTag().getInt("nameless_disk") : 0;
    }

    /** bit 0 = disc 1, bit 1 = disc 2, bit 2 = disc 3 (in the inventory, including the off hand). */
    static int disks(ServerPlayer p) {
        Inventory inv = p.getInventory();
        int mask = 0;
        for (int i = 0; i < inv.getContainerSize(); i++) {
            int n = disk(inv.getItem(i));
            if (n >= 1 && n <= 3) {
                mask |= 1 << (n - 1);
            }
        }
        return mask;
    }

    static void openComputer(ServerPlayer p) {
        MinecraftServer s = p.server;
        int[] c = new int[6];
        for (int n = 1; n <= 3; n++) {
            c[(n - 1) * 2] = score(s, "#d" + n + "x", "bz.var");
            c[(n - 1) * 2 + 1] = score(s, "#d" + n + "z", "bz.var");
        }
        Net.send(p, new Net.Pc(score(s, "#chapter", "bz.state"), disks(p), c));
    }

    static void run(ServerPlayer p, String cmd) {
        if (!cmd.equals("admin:discOpen")) {
            return;
        }
        int chapter = score(p.server, "#chapter", "bz.state");
        int mask = disks(p);
        int code;
        if (chapter >= 13) {
            code = 3;                       // already opened
        } else if (chapter != 12) {
            code = 4;                       // nothing to open yet
        } else if (mask != 7) {
            code = 1;                       // missing discs
        } else if (!p.level().dimension().equals(Level.OVERWORLD)) {
            code = 2;
        } else {
            code = 0;
            Inventory inv = p.getInventory();
            for (int i = 0; i < inv.getContainerSize(); i++) {
                if (disk(inv.getItem(i)) > 0) {
                    inv.setItem(i, ItemStack.EMPTY);
                }
            }
            internal = true;
            try {
                p.server.getCommands().performPrefixedCommand(
                        p.createCommandSourceStack().withPermission(2).withSuppressedOutput(), "function nameless:ch13/open");
            } finally {
                internal = false;
            }
        }
        Net.send(p, new Net.Reply(code, mask));
    }
}
