scoreboard players remove @s th_charge 1
# not holding right-click any more (no hold signal for ~4 ticks): cancel
scoreboard players remove @s th_hold 1
execute if score @s th_hold matches ..0 run return run function curses:ten_hearts/beam_cancel
# lost too much life while charging: cancel
execute if score @s th_cur matches ..200 run return run function curses:ten_hearts/beam_cancel
# refresh the bar every 3 ticks
scoreboard players operation @s th_t1 = @s th_charge
scoreboard players operation @s th_t1 %= #3 th_const
execute if score @s th_t1 matches 0 run function curses:ten_hearts/beam_bar_push
# slow the player down a bit while charging (Slowness I; expires by itself)
execute if score @s th_t1 matches 0 run effect give @s minecraft:slowness 1 0 true
execute if score @s th_charge matches 0 run function curses:ten_hearts/beam_fire
