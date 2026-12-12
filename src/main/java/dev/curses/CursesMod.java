package dev.curses;

import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.networking.v1.PayloadTypeRegistry;
import net.fabricmc.fabric.api.networking.v1.ServerPlayNetworking;
import net.minecraft.server.network.ServerPlayerEntity;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class CursesMod implements ModInitializer {
    public static final String MOD_ID = "curses";
    /** Command tag that the datapack functions add/remove on a player while Ten Hearts is active. */
    public static final String TEN_HEARTS_TAG = "curses_ten_hearts";
    /** Set by the datapack only while its own 30-second heal is being applied. */
    public static final String ALLOW_HEAL_TAG = "curses_allow_heal";
    /** Added when the player right-clicks the air with an empty hand; the datapack starts the beam charge. */
    public static final String BEAM_REQUEST_TAG = "curses_beam_request";
    /** Refreshed every tick while the player keeps holding right-click; the datapack cancels the charge when it stops. */
    public static final String BEAM_HOLD_TAG = "curses_beam_hold";
    public static final Logger LOGGER = LoggerFactory.getLogger(MOD_ID);

    @Override
    public void onInitialize() {
        PayloadTypeRegistry.playC2S().register(BeamPayload.ID, BeamPayload.CODEC);
        PayloadTypeRegistry.playC2S().register(BeamHoldPayload.ID, BeamHoldPayload.CODEC);
        ServerPlayNetworking.registerGlobalReceiver(BeamPayload.ID, (payload, context) -> {
            ServerPlayerEntity player = context.player();
            if (player.getCommandTags().contains(TEN_HEARTS_TAG)
                    && player.getMainHandStack().isEmpty()
                    && player.getOffHandStack().isEmpty()) {
                player.addCommandTag(BEAM_REQUEST_TAG);
                player.addCommandTag(BEAM_HOLD_TAG);
            }
        });
        ServerPlayNetworking.registerGlobalReceiver(BeamHoldPayload.ID, (payload, context) -> {
            ServerPlayerEntity player = context.player();
            if (player.getCommandTags().contains(TEN_HEARTS_TAG)
                    && player.getMainHandStack().isEmpty()
                    && player.getOffHandStack().isEmpty()) {
                player.addCommandTag(BEAM_HOLD_TAG);
            }
        });
        LOGGER.info("Curses mod loaded (Ten Hearts).");
    }
}
