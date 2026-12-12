package dev.curses;

import net.fabricmc.api.ModInitializer;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class CursesMod implements ModInitializer {
    public static final String MOD_ID = "curses";
    /** Command tag that the datapack functions add/remove on a player while Ten Hearts is active. */
    public static final String TEN_HEARTS_TAG = "curses_ten_hearts";
    /** Set by the datapack only while its own 60-second heal is being applied. */
    public static final String ALLOW_HEAL_TAG = "curses_allow_heal";
    public static final Logger LOGGER = LoggerFactory.getLogger(MOD_ID);

    @Override
    public void onInitialize() {
        LOGGER.info("Curses mod loaded (Ten Hearts).");
    }
}
