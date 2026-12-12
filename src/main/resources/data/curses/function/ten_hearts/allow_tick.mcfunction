scoreboard players remove @s th_allowt 1
execute if score @s th_cur >= @s th_allow run scoreboard players set @s th_allow 0
execute if score @s th_allowt matches ..0 run scoreboard players set @s th_allow 0
