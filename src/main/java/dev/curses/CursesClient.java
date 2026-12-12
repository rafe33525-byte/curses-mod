package dev.curses;

import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents;
import net.fabricmc.fabric.api.client.networking.v1.ClientPlayNetworking;
import net.minecraft.util.hit.HitResult;

/**
 * Minecraft sends nothing to the server when you right-click the air with an empty hand,
 * so the client has to tell the server itself.
 */
public class CursesClient implements ClientModInitializer {
    private boolean wasDown = false;

    @Override
    public void onInitializeClient() {
        ClientTickEvents.END_CLIENT_TICK.register(client -> {
            boolean down = client.options.useKey.isPressed();
            if (down && !wasDown
                    && client.player != null
                    && client.currentScreen == null
                    && client.player.getMainHandStack().isEmpty()
                    && client.player.getOffHandStack().isEmpty()
                    && (client.crosshairTarget == null || client.crosshairTarget.getType() == HitResult.Type.MISS)) {
                ClientPlayNetworking.send(new BeamPayload());
            }
            wasDown = down;
        });
    }
}
