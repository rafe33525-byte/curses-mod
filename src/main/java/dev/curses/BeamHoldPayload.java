package dev.curses;

import net.minecraft.network.RegistryByteBuf;
import net.minecraft.network.codec.PacketCodec;
import net.minecraft.network.packet.CustomPayload;
import net.minecraft.util.Identifier;

/** Sent every tick while the player keeps holding right-click with empty hands. Stops = beam cancels. */
public record BeamHoldPayload() implements CustomPayload {
    public static final CustomPayload.Id<BeamHoldPayload> ID =
            new CustomPayload.Id<>(Identifier.of(CursesMod.MOD_ID, "beam_hold"));
    public static final PacketCodec<RegistryByteBuf, BeamHoldPayload> CODEC = PacketCodec.unit(new BeamHoldPayload());

    @Override
    public CustomPayload.Id<? extends CustomPayload> getId() {
        return ID;
    }
}
