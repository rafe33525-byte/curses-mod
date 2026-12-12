package dev.curses;

import net.minecraft.network.RegistryByteBuf;
import net.minecraft.network.codec.PacketCodec;
import net.minecraft.network.packet.CustomPayload;
import net.minecraft.util.Identifier;

/** Tiny message the client sends to the server: "I right-clicked the air with an empty hand". */
public record BeamPayload() implements CustomPayload {
    public static final CustomPayload.Id<BeamPayload> ID =
            new CustomPayload.Id<>(Identifier.of(CursesMod.MOD_ID, "beam"));
    public static final PacketCodec<RegistryByteBuf, BeamPayload> CODEC = PacketCodec.unit(new BeamPayload());

    @Override
    public CustomPayload.Id<? extends CustomPayload> getId() {
        return ID;
    }
}
