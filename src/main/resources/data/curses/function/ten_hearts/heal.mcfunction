# Spend 1/9 of the bar (900) and heal exactly 1 heart (200), never above max health
scoreboard players set @s th_focus 0
scoreboard players remove @s th_timer 900
scoreboard players operation @s th_allow = @s th_cur
scoreboard players add @s th_allow 200
execute if score @s th_allow > @s th_max100 run scoreboard players operation @s th_allow = @s th_max100
scoreboard players set @s th_allowt 10
scoreboard players set @s th_dirty 1
tag @s add curses_allow_heal
effect give @s minecraft:instant_health 1 0 true
particle minecraft:heart ~ ~1.2 ~ 0.3 0.3 0.3 0 6 normal
playsound minecraft:entity.experience_orb.pickup player @a ~ ~ ~ 1 0.8
