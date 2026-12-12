# Health went down since last tick = the player was hurt. Force the loss to be exactly 1 heart (200 = 2 hp x100).
scoreboard players set @s th_timer 0
scoreboard players set @s th_allow 0
tag @s remove curses_allow_heal
scoreboard players set @s th_allowt 0
scoreboard players set @s th_dirty 1
scoreboard players operation @s th_target = @s th_last
scoreboard players remove @s th_target 200
# Less than 1 heart would be left: the hit is lethal
execute if score @s th_target matches ..99 run return run function curses:ten_hearts/lethal
# Hit was smaller than a heart: take away the difference
execute if score @s th_cur > @s th_target run function curses:ten_hearts/clamp_to_target
# Hit was bigger than a heart: give the difference back
execute if score @s th_cur < @s th_target run function curses:ten_hearts/refund
