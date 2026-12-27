package pl.nameless.horror.client;

import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.client.gui.screens.ShareToLanScreen;
import net.minecraft.client.gui.screens.TitleScreen;
import net.minecraft.server.MinecraftServer;
import net.minecraftforge.api.distmarker.Dist;
import net.minecraftforge.client.event.RegisterGuiOverlaysEvent;
import net.minecraftforge.client.event.RenderGuiOverlayEvent;
import net.minecraftforge.client.event.ScreenEvent;
import net.minecraftforge.client.gui.overlay.VanillaGuiOverlay;
import net.minecraftforge.event.TickEvent;
import net.minecraftforge.eventbus.api.SubscribeEvent;
import net.minecraftforge.fml.common.Mod;
import pl.nameless.horror.NamelessMod;
import pl.nameless.horror.Story;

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
        if (e.getNewScreen() instanceof TitleScreen) {
            if (!DesktopFx.asked()) {
                e.setNewScreen(new ConsentScreen());
            } else if (Corrupt.on()) {
                e.setNewScreen(new CorruptedTitleScreen(false));
            } else {
                DesktopFx.restoreWallpaper();          // only if it is still ours (the story is over)
            }
        } else if (e.getNewScreen() instanceof ShareToLanScreen) {
            // "Open to LAN" is the way to switch cheats on: after the first boss it crashes the game instead
            MinecraftServer server = Minecraft.getInstance().getSingleplayerServer();
            if (server != null && Story.cheatsLocked(server)) {
                e.setCanceled(true);
                ClientFx.lockdown();
            }
        }
    }

    @SubscribeEvent
    public static void overlay(RenderGuiOverlayEvent.Pre e) {
        if (ClientFx.covered() && e.getOverlay().id().equals(VanillaGuiOverlay.CHAT_PANEL.id())) {
            e.setCanceled(true);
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
