scoreboard players set @s th_timer 0
# Heal exactly 1 heart (200), but never above max health
scoreboard players operation @s th_allow = @s th_cur
scoreboard players add @s th_allow 200
execute if score @s th_allow > @s th_max100 run scoreboard players operation @s th_allow = @s th_max100
scoreboard players set @s th_allowt 10
scoreboard players set @s th_dirty 1
tag @s add curses_allow_heal
effect give @s minecraft:instant_health 1 0 true
particle minecraft:heart ~ ~1.2 ~ 0.3 0.3 0.3 0 6 normal
