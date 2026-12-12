# Below half of max health?
scoreboard players operation @s th_t1 = @s th_max100
scoreboard players operation @s th_t1 /= #2 th_const
execute if score @s th_cur < @s th_t1 unless score @s th_heartbeat matches 1 run function curses:ten_hearts/heartbeat_on
execute unless score @s th_cur < @s th_t1 if score @s th_heartbeat matches 1 run function curses:ten_hearts/heartbeat_off
