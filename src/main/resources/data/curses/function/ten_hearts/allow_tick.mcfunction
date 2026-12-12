scoreboard players remove @s th_allowt 1
execute if score @s th_cur >= @s th_allow run scoreboard players set @s th_allow 0
execute if score @s th_allowt matches ..0 run scoreboard players set @s th_allow 0
execute unless score @s th_allow matches 1.. run tag @s remove curses_allow_heal
