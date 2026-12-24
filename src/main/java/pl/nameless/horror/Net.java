package pl.nameless.horror;

import net.minecraft.network.FriendlyByteBuf;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerPlayer;
import net.minecraftforge.api.distmarker.Dist;
import net.minecraftforge.fml.DistExecutor;
import net.minecraftforge.network.NetworkDirection;
import net.minecraftforge.network.NetworkEvent;
import net.minecraftforge.network.NetworkRegistry;
import net.minecraftforge.network.PacketDistributor;
import net.minecraftforge.network.simple.SimpleChannel;
import pl.nameless.horror.client.ClientFx;

import java.util.Optional;
import java.util.function.Supplier;

public final class Net {
    private static final String VERSION = "2";
    public static final SimpleChannel CH = NetworkRegistry.newSimpleChannel(
            new ResourceLocation(NamelessMod.ID, "main"), () -> VERSION, VERSION::equals, VERSION::equals);

    /** server -> client: a screen effect. */
    public record Fx(String type, int ticks) { }
    /** server -> client: open the computer. coords = x1,z1,x2,z2,x3,z3 of the discs. */
    public record Pc(int chapter, int disks, int[] coords) { }
    /** client -> server: a command typed on the computer. */
    public record Run(String cmd) { }
    /** server -> client: answer to Run. */
    public record Reply(int code, int disks) { }

    static void register() {
        CH.registerMessage(0, Fx.class,
                (m, b) -> { b.writeUtf(m.type()); b.writeVarInt(m.ticks()); },
                b -> new Fx(b.readUtf(), b.readVarInt()), Net::onFx, Optional.of(NetworkDirection.PLAY_TO_CLIENT));
        CH.registerMessage(1, Pc.class, Net::writePc, Net::readPc, Net::onPc,
                Optional.of(NetworkDirection.PLAY_TO_CLIENT));
        CH.registerMessage(2, Run.class, (m, b) -> b.writeUtf(m.cmd()), b -> new Run(b.readUtf(64)), Net::onRun,
                Optional.of(NetworkDirection.PLAY_TO_SERVER));
        CH.registerMessage(3, Reply.class,
                (m, b) -> { b.writeVarInt(m.code()); b.writeVarInt(m.disks()); },
                b -> new Reply(b.readVarInt(), b.readVarInt()), Net::onReply,
                Optional.of(NetworkDirection.PLAY_TO_CLIENT));
    }

    private static void writePc(Pc m, FriendlyByteBuf b) {
        b.writeVarInt(m.chapter());
        b.writeVarInt(m.disks());
        for (int i = 0; i < 6; i++) {
            b.writeInt(m.coords()[i]);
        }
    }

    private static Pc readPc(FriendlyByteBuf b) {
        int chapter = b.readVarInt();
        int disks = b.readVarInt();
        int[] c = new int[6];
        for (int i = 0; i < 6; i++) {
            c[i] = b.readInt();
        }
        return new Pc(chapter, disks, c);
    }

    public static void send(ServerPlayer p, Object msg) {
        CH.send(PacketDistributor.PLAYER.with(() -> p), msg);
    }

    private static void onFx(Fx m, Supplier<NetworkEvent.Context> ctx) {
        ctx.get().enqueueWork(() -> DistExecutor.unsafeRunWhenOn(Dist.CLIENT,
                () -> () -> ClientFx.handle(m.type(), m.ticks())));
        ctx.get().setPacketHandled(true);
    }

    private static void onPc(Pc m, Supplier<NetworkEvent.Context> ctx) {
        ctx.get().enqueueWork(() -> DistExecutor.unsafeRunWhenOn(Dist.CLIENT,
                () -> () -> ClientFx.openComputer(m.chapter(), m.disks(), m.coords())));
        ctx.get().setPacketHandled(true);
    }

    private static void onRun(Run m, Supplier<NetworkEvent.Context> ctx) {
        ServerPlayer p = ctx.get().getSender();
        ctx.get().enqueueWork(() -> {
            if (p != null) {
                Story.run(p, m.cmd());
            }
        });
        ctx.get().setPacketHandled(true);
    }

    private static void onReply(Reply m, Supplier<NetworkEvent.Context> ctx) {
        ctx.get().enqueueWork(() -> DistExecutor.unsafeRunWhenOn(Dist.CLIENT,
                () -> () -> ClientFx.reply(m.code(), m.disks())));
        ctx.get().setPacketHandled(true);
    }
}
