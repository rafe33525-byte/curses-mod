scoreboard players remove @s th_charge 1
# lost too much life while charging: cancel
execute if score @s th_cur matches ..200 run return run function curses:ten_hearts/beam_cancel
# refresh the bar every 3 ticks
scoreboard players operation @s th_t1 = @s th_charge
scoreboard players operation @s th_t1 %= #3 th_const
execute if score @s th_t1 matches 0 run function curses:ten_hearts/beam_bar_push
execute if score @s th_charge matches 0 run function curses:ten_hearts/beam_fire
