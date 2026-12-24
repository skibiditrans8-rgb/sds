package pl.nameless.horror.client;

import net.minecraftforge.fml.loading.FMLPaths;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;

/** Remembers (also across game restarts) that the main menu is broken. */
public final class Corrupt {
    private static Boolean cache;

    private static Path file() {
        return FMLPaths.CONFIGDIR.get().resolve("nameless_menu.txt");
    }

    public static boolean on() {
        if (cache == null) {
            cache = Files.exists(file());
        }
        return cache;
    }

    public static void set(boolean v) {
        cache = v;
        try {
            if (v) {
                Files.writeString(file(), "The menu is corrupted by the story of Nameless. Delete this file to fix it.\n");
            } else {
                Files.deleteIfExists(file());
            }
        } catch (IOException e) {
            pl.nameless.horror.NamelessMod.LOG.warn("Nameless: could not save the menu state", e);
        }
    }
}
