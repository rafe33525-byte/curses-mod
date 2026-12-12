package dev.curses;

import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents;
import net.fabricmc.fabric.api.client.networking.v1.ClientPlayNetworking;
import net.minecraft.util.hit.HitResult;

/**
 * Minecraft sends nothing to the server when you right-click with an empty hand,
 * so the client tells the server: once when the click starts (in the air), then every tick while held.
 */
public class CursesClient implements ClientModInitializer {
    private boolean wasDown = false;

    @Override
    public void onInitializeClient() {
        ClientTickEvents.END_CLIENT_TICK.register(client -> {
            boolean down = client.options.useKey.isPressed();
            boolean emptyHands = client.player != null
                    && client.currentScreen == null
                    && client.player.getMainHandStack().isEmpty()
                    && client.player.getOffHandStack().isEmpty();
            if (down && emptyHands) {
                if (!wasDown) {
                    boolean air = client.crosshairTarget == null
                            || client.crosshairTarget.getType() == HitResult.Type.MISS;
                    if (air) {
                        ClientPlayNetworking.send(new BeamPayload());
                    }
                } else {
                    ClientPlayNetworking.send(new BeamHoldPayload());
                }
            }
            wasDown = down;
        });
    }
}
