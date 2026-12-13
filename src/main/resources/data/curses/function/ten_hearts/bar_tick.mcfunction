# Refresh the HUD every half second, immediately when something changes, and every tick while the beam charges.
execute if score @s th_tick matches 0 run scoreboard players set @s th_dirty 1
execute if score @s th_tick matches 10 run scoreboard players set @s th_dirty 1
execute if score @s th_charge matches 1.. run scoreboard players set @s th_dirty 1
execute if score @s th_dirty matches 1 run function curses:ten_hearts/bar_push
scoreboard players set @s th_dirty 0
