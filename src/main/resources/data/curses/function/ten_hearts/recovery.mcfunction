# The top bar ("soul") refills very slowly by itself: 1 unit per tick.
# 900 units (45 seconds) = 1/9 of the bar = 1 heart. Full bar = 8100 units = 405 seconds.
# It never heals on its own: you have to crouch to spend it.
execute if score @s th_timer matches 8100.. run return run scoreboard players set @s th_timer 8100
scoreboard players add @s th_timer 1
