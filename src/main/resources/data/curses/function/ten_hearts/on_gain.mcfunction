# Health went up since last tick. Only our own heal (th_allow) is permitted; anything else is undone.
scoreboard players operation @s th_target = @s th_last
execute if score @s th_allow matches 1.. run scoreboard players operation @s th_target = @s th_allow
execute if score @s th_cur > @s th_target run function curses:ten_hearts/clamp_to_target
