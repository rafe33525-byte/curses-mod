# th_dealt counts damage you dealt in tenths of a health point (1 heart = 20 units).
# 1 unit = 22.5 soul, so 2 hearts of damage = 450 soul = HALF a soul heart (a soul heart is 900).
scoreboard players operation @s th_t1 = @s th_dealt
scoreboard players operation @s th_t1 *= #45 th_const
scoreboard players operation @s th_t1 /= #2 th_const
scoreboard players operation @s th_timer += @s th_t1
scoreboard players set @s th_dealt 0
execute if score @s th_timer matches 8101.. run scoreboard players set @s th_timer 8100
scoreboard players set @s th_dirty 1
