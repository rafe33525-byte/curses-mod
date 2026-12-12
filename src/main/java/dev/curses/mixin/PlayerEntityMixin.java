package dev.curses.mixin;

import dev.curses.CursesMod;
import net.minecraft.entity.player.PlayerEntity;
import net.minecraft.server.network.ServerPlayerEntity;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/** Ten Hearts: actions (running, jumping, fighting...) never use up hunger, so the bar stays full. */
@Mixin(PlayerEntity.class)
public abstract class PlayerEntityMixin {

    @Inject(method = "addExhaustion", at = @At("HEAD"), cancellable = true)
    private void curses$noHunger(float exhaustion, CallbackInfo ci) {
        if ((Object) this instanceof ServerPlayerEntity player
                && player.getCommandTags().contains(CursesMod.TEN_HEARTS_TAG)) {
            ci.cancel();
        }
    }
}
