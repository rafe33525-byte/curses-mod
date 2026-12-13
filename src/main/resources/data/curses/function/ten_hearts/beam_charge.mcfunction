scoreboard players remove @s th_charge 1
# not holding right-click any more (no hold signal for ~4 ticks): cancel
scoreboard players remove @s th_hold 1
execute if score @s th_hold matches ..0 run return run function curses:ten_hearts/beam_cancel
# lost too much life while charging: cancel
execute if score @s th_cur matches ..400 run return run function curses:ten_hearts/beam_cancel
execute if score @s th_charge matches 0 run function curses:ten_hearts/beam_fire
