# Update twice per second, or immediately after damage / healing.
execute if score @s th_tick matches 0 run scoreboard players set @s th_dirty 1
execute if score @s th_tick matches 10 run scoreboard players set @s th_dirty 1
execute if score @s th_dirty matches 1 run function curses:ten_hearts/bar_push
scoreboard players set @s th_dirty 0
