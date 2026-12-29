package pl.nameless.horror;

import com.mojang.logging.LogUtils;
import net.minecraft.world.item.BlockItem;
import net.minecraft.world.item.CreativeModeTabs;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.SoundType;
import net.minecraft.world.level.block.state.BlockBehaviour;
import net.minecraftforge.common.MinecraftForge;
import net.minecraftforge.event.BuildCreativeModeTabContentsEvent;
import net.minecraftforge.eventbus.api.IEventBus;
import net.minecraftforge.fml.common.Mod;
import net.minecraftforge.fml.javafmlmod.FMLJavaModLoadingContext;
import net.minecraftforge.registries.DeferredRegister;
import net.minecraftforge.registries.ForgeRegistries;
import net.minecraftforge.registries.RegistryObject;
import org.slf4j.Logger;

/** The Java part of Nameless: the computer, the screen effects, the corrupted menu and the /nameless command. */
@Mod(NamelessMod.ID)
public class NamelessMod {
    public static final String ID = "nameless";
    public static final Logger LOG = LogUtils.getLogger();

    public static final DeferredRegister<Block> BLOCKS = DeferredRegister.create(ForgeRegistries.BLOCKS, ID);
    public static final DeferredRegister<Item> ITEMS = DeferredRegister.create(ForgeRegistries.ITEMS, ID);

    public static final RegistryObject<Block> COMPUTER = BLOCKS.register("computer",
            () -> new ComputerBlock(BlockBehaviour.Properties.of().strength(1.2F).sound(SoundType.METAL)
                    .noOcclusion().lightLevel(s -> 6)));
    public static final RegistryObject<Item> COMPUTER_ITEM = ITEMS.register("computer",
            () -> new BlockItem(COMPUTER.get(), new Item.Properties().stacksTo(1)));

    public NamelessMod() {
        IEventBus bus = FMLJavaModLoadingContext.get().getModEventBus();
        BLOCKS.register(bus);
        ITEMS.register(bus);
        bus.addListener(this::tabs);
        Net.register();
        MinecraftForge.EVENT_BUS.addListener(NamelessCommands::register);
        MinecraftForge.EVENT_BUS.addListener(Story::command);
        MinecraftForge.EVENT_BUS.addListener(Story::boat);
        MinecraftForge.EVENT_BUS.addListener(Timer::tick);
        LOG.info("Nameless: Java part loaded");
    }

    private void tabs(BuildCreativeModeTabContentsEvent e) {
        if (e.getTabKey() == CreativeModeTabs.FUNCTIONAL_BLOCKS) {
            e.accept(new ItemStack(COMPUTER_ITEM.get()));
        }
    }
}
