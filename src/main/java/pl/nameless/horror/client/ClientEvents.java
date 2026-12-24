package pl.nameless.horror.client;

import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.client.gui.screens.TitleScreen;
import net.minecraftforge.api.distmarker.Dist;
import net.minecraftforge.client.event.RegisterGuiOverlaysEvent;
import net.minecraftforge.client.event.ScreenEvent;
import net.minecraftforge.event.TickEvent;
import net.minecraftforge.eventbus.api.SubscribeEvent;
import net.minecraftforge.fml.common.Mod;
import pl.nameless.horror.NamelessMod;

@Mod.EventBusSubscriber(modid = NamelessMod.ID, value = Dist.CLIENT)
public final class ClientEvents {
    @SubscribeEvent
    public static void tick(TickEvent.ClientTickEvent e) {
        if (e.phase == TickEvent.Phase.END) {
            ClientFx.tick();
        }
    }

    @SubscribeEvent
    public static void opening(ScreenEvent.Opening e) {
        if (e.getNewScreen() instanceof TitleScreen && Corrupt.on()) {
            e.setNewScreen(new CorruptedTitleScreen(false));
        }
    }

    @SubscribeEvent
    public static void render(ScreenEvent.Render.Post e) {
        Screen s = e.getScreen();
        if (Minecraft.getInstance().level != null && !(s instanceof ComputerScreen)) {
            ClientFx.render(e.getGuiGraphics(), s.width, s.height);
        }
    }

    @Mod.EventBusSubscriber(modid = NamelessMod.ID, value = Dist.CLIENT, bus = Mod.EventBusSubscriber.Bus.MOD)
    public static final class ModBus {
        @SubscribeEvent
        public static void overlays(RegisterGuiOverlaysEvent e) {
            e.registerAboveAll("fx", (gui, g, partialTick, w, h) -> ClientFx.render(g, w, h));
        }
    }
}
