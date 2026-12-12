package dev.curses.mixin;

import dev.curses.CursesMod;
import net.minecraft.entity.LivingEntity;
import net.minecraft.entity.damage.DamageSource;
import net.minecraft.registry.tag.DamageTypeTags;
import net.minecraft.server.network.ServerPlayerEntity;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.ModifyVariable;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;
import java.util.Set;

/**
 * Ten Hearts: every damage event that reaches a cursed player deals exactly 2 health (1 heart).
 * This runs on the final damage number (after armor and effects), before health is reduced.
 */
@Mixin(LivingEntity.class)
public abstract class LivingEntityMixin {

    @Inject(method = "modifyAppliedDamage", at = @At("RETURN"), cancellable = true)
    private void curses$capDamageToOneHeart(DamageSource source, float amount, CallbackInfoReturnable<Float> cir) {
        if (!((Object) this instanceof ServerPlayerEntity player)) {
            return;
        }
        if (!player.getCommandTags().contains(CursesMod.TEN_HEARTS_TAG)) {
            return;
        }
        // Void and /kill must still kill.
        if (source.isIn(DamageTypeTags.BYPASSES_INVULNERABILITY)) {
            return;
        }
        if (amount <= 0.0f) {
            return;
        }
        cir.setReturnValue(2.0f);
    }
    /**
     * Ten Hearts: no healing except the curse's own 60-second heal.
     * This stops natural regeneration (full hunger), potions, golden apples, etc. for cursed players only.
     */
    @Inject(method = "heal", at = @At("HEAD"), cancellable = true)
    private void curses$blockHealing(float amount, CallbackInfo ci) {
        if (!((Object) this instanceof ServerPlayerEntity player)) {
            return;
        }
        Set<String> tags = player.getCommandTags();
        if (tags.contains(CursesMod.TEN_HEARTS_TAG) && !tags.contains(CursesMod.ALLOW_HEAL_TAG)) {
            ci.cancel();
        }
    }

    /**
     * Ten Hearts: the curse's own heal may restore at most 2 health (1 heart).
     * (Instant Health normally heals 4, which was giving 2 hearts.)
     */
    @ModifyVariable(method = "heal", at = @At("HEAD"), argsOnly = true)
    private float curses$capHealToOneHeart(float amount) {
        if ((Object) this instanceof ServerPlayerEntity player) {
            Set<String> tags = player.getCommandTags();
            if (tags.contains(CursesMod.TEN_HEARTS_TAG) && tags.contains(CursesMod.ALLOW_HEAL_TAG)) {
                return Math.min(amount, 2.0f);
            }
        }
        return amount;
    }
}
