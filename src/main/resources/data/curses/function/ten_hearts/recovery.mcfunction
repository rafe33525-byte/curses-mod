# Waiting for a heal to land: do not count.
execute if score @s th_allow matches 1.. run return 0
# Full health: nothing to recover, timer stays at 0.
execute if score @s th_cur >= @s th_max100 run return run scoreboard players set @s th_timer 0
scoreboard players add @s th_timer 1
# 1200 ticks = 60 seconds
execute if score @s th_timer matches 1200.. run function curses:ten_hearts/heal
