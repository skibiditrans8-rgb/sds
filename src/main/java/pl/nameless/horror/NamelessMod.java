package pl.nameless.horror;

import com.mojang.logging.LogUtils;
import net.minecraftforge.fml.common.Mod;
import org.slf4j.Logger;

@Mod(NamelessMod.ID)
public class NamelessMod {
    public static final String ID = "nameless";
    public static final Logger LOG = LogUtils.getLogger();

    public NamelessMod() {
        LOG.info("Nameless: Java part loaded");
    }
}
