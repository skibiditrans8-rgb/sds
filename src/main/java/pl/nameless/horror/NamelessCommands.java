package pl.nameless.horror;

import com.mojang.brigadier.arguments.DoubleArgumentType;
import com.mojang.brigadier.arguments.IntegerArgumentType;
import com.mojang.brigadier.arguments.StringArgumentType;
import com.mojang.brigadier.context.CommandContext;
import com.mojang.brigadier.exceptions.CommandSyntaxException;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.commands.Commands;
import net.minecraft.commands.arguments.EntityArgument;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.registries.Registries;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.resources.ResourceKey;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.level.Level;
import net.minecraft.world.phys.Vec3;
import net.minecraft.world.phys.shapes.VoxelShape;
import net.minecraftforge.event.RegisterCommandsEvent;

/**
 * /nameless fx <players> <glitch|error|crash|kick|corrupt|restore|purple|blackout|timer|meltdown|theend> [ticks]
 * /nameless launch <players> <strength> <up>   (knocks players away from where the command runs)
 * /nameless newgame <players>                  (empty inventory, world spawn, first morning)
 * /nameless step <near> <far>                  (the figure running it walks towards the player, around walls)
 */
public final class NamelessCommands {
    public static void register(RegisterCommandsEvent e) {
        e.getDispatcher().register(Commands.literal("nameless").requires(s -> s.hasPermission(2))
                .then(Commands.literal("fx").then(Commands.argument("targets", EntityArgument.players())
                        .then(Commands.argument("type", StringArgumentType.word())
                                .executes(c -> fx(c, 40))
                                .then(Commands.argument("ticks", IntegerArgumentType.integer(0, 72000))
                                        .executes(c -> fx(c, IntegerArgumentType.getInteger(c, "ticks")))))))
                .then(Commands.literal("launch").then(Commands.argument("targets", EntityArgument.players())
                        .then(Commands.argument("strength", DoubleArgumentType.doubleArg(0, 10))
                                .then(Commands.argument("up", DoubleArgumentType.doubleArg(-5, 5))
                                        .executes(NamelessCommands::launch)))))
                .then(Commands.literal("step").then(Commands.argument("near", DoubleArgumentType.doubleArg(0, 2))
                        .then(Commands.argument("far", DoubleArgumentType.doubleArg(0, 2))
                                .executes(NamelessCommands::step))))
                .then(Commands.literal("newgame").then(Commands.argument("targets", EntityArgument.players())
                        .executes(NamelessCommands::newGame))));
    }

    /** The figure running the command goes one step along the way to the nearest player (far away it hurries). */
    private static int step(CommandContext<CommandSourceStack> c) throws CommandSyntaxException {
        Entity figure = c.getSource().getEntityOrException();
        ServerLevel level = (ServerLevel) figure.level();
        ServerPlayer target = null;
        for (ServerPlayer p : level.players()) {
            if (!p.isSpectator() && (target == null || p.distanceToSqr(figure) < target.distanceToSqr(figure))) {
                target = p;
            }
        }
        if (target == null) {
            return 0;
        }
        Chase.Grid grid = grid(level);
        double[] way = Chase.next(grid, figure.getX(), figure.getY(), figure.getZ(),
                target.getX(), target.getY(), target.getZ());
        if (way == null) {
            return 0;
        }
        double speed = DoubleArgumentType.getDouble(c, way[3] > 18 ? "far" : "near");
        double[] to = Chase.advance(grid, figure.getX(), figure.getY(), figure.getZ(), way, speed);
        double dx = to[0] - figure.getX(), dz = to[2] - figure.getZ();
        float yaw = dx * dx + dz * dz > 1.0E-6 ? (float) Math.toDegrees(Math.atan2(-dx, dz)) : figure.getYRot();
        figure.moveTo(to[0], to[1], to[2], yaw, 0.0F);
        figure.setYHeadRot(yaw);
        return 1;
    }

    private static Chase.Grid grid(ServerLevel level) {
        BlockPos.MutableBlockPos at = new BlockPos.MutableBlockPos();
        return new Chase.Grid() {
            @Override
            public boolean open(int x, int y, int z) {
                return level.getBlockState(at.set(x, y, z)).getCollisionShape(level, at).isEmpty();
            }

            @Override
            public boolean floor(int x, int y, int z) {
                VoxelShape shape = level.getBlockState(at.set(x, y, z)).getCollisionShape(level, at);
                return !shape.isEmpty() && shape.max(Direction.Axis.Y) <= 1.0;
            }
        };
    }

    /** "Everything resets": the player starts again like in a new world. */
    private static int newGame(CommandContext<CommandSourceStack> c) throws CommandSyntaxException {
        MinecraftServer server = c.getSource().getServer();
        ServerLevel overworld = server.overworld();
        BlockPos spawn = overworld.getSharedSpawnPos();
        overworld.getChunkAt(spawn);
        int y = overworld.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES,
                spawn.getX(), spawn.getZ());
        int n = 0;
        for (ServerPlayer p : EntityArgument.getPlayers(c, "targets")) {
            removeComputer(server, p);
            p.getInventory().clearContent();
            p.getEnderChestInventory().clearContent();
            p.setExperienceLevels(0);
            p.setExperiencePoints(0);
            p.removeAllEffects();
            p.setHealth(p.getMaxHealth());
            p.getFoodData().setFoodLevel(20);
            p.setRespawnPosition(Level.OVERWORLD, null, 0.0F, false, false);
            p.teleportTo(overworld, spawn.getX() + 0.5, y, spawn.getZ() + 0.5, p.getYRot(), 0.0F);
            p.removeTag("nameless.pc");
            n++;
        }
        overworld.setDayTime(0L);
        return n;
    }

    private static void removeComputer(MinecraftServer server, ServerPlayer p) {
        CompoundTag keep = p.getPersistentData().getCompound(Player.PERSISTED_NBT_TAG);
        if (!keep.contains("nameless_pc")) {
            return;
        }
        ServerLevel level = server.getLevel(ResourceKey.create(Registries.DIMENSION,
                new ResourceLocation(keep.getString("nameless_pc_dim"))));
        if (level != null) {
            BlockPos at = BlockPos.of(keep.getLong("nameless_pc"));
            level.getChunkAt(at);
            if (level.getBlockState(at).is(NamelessMod.COMPUTER.get())) {
                level.removeBlock(at, false);
            }
        }
        keep.remove("nameless_pc");
        keep.remove("nameless_pc_dim");
    }

    private static int fx(CommandContext<CommandSourceStack> c, int ticks) throws CommandSyntaxException {
        String type = StringArgumentType.getString(c, "type");
        int n = 0;
        for (ServerPlayer p : EntityArgument.getPlayers(c, "targets")) {
            Net.send(p, new Net.Fx(type, ticks));
            n++;
        }
        return n;
    }

    private static int launch(CommandContext<CommandSourceStack> c) throws CommandSyntaxException {
        Vec3 from = c.getSource().getPosition();
        double k = DoubleArgumentType.getDouble(c, "strength");
        double up = DoubleArgumentType.getDouble(c, "up");
        int n = 0;
        for (ServerPlayer p : EntityArgument.getPlayers(c, "targets")) {
            Vec3 d = p.position().subtract(from);
            d = new Vec3(d.x, 0, d.z);
            if (d.lengthSqr() < 1.0E-4) {
                d = Vec3.directionFromRotation(0, p.getYRot()).scale(-1);
            }
            d = d.normalize().scale(k);
            p.setDeltaMovement(d.x, up, d.z);
            p.hurtMarked = true;
            n++;
        }
        return n;
    }
}
