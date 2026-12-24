package pl.nameless.horror;

import com.mojang.brigadier.arguments.DoubleArgumentType;
import com.mojang.brigadier.arguments.IntegerArgumentType;
import com.mojang.brigadier.arguments.StringArgumentType;
import com.mojang.brigadier.context.CommandContext;
import com.mojang.brigadier.exceptions.CommandSyntaxException;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.commands.Commands;
import net.minecraft.commands.arguments.EntityArgument;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.phys.Vec3;
import net.minecraftforge.event.RegisterCommandsEvent;

/**
 * /nameless fx <players> <glitch|error|crash|kick|corrupt|restore|purple> [ticks]
 * /nameless launch <players> <strength> <up>   (knocks players away from where the command runs)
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
                                        .executes(NamelessCommands::launch))))));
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
