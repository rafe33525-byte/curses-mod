# Macro: needs "id". The bar value is the real heal timer (0-1200 ticks).
$execute store result bossbar curses:heart_recovery_$(id) value run scoreboard players get @s th_timer
$execute if score @s th_cur >= @s th_max100 run bossbar set curses:heart_recovery_$(id) name [{"text":"Heart Recovery ","color":"#DC143C"},{"text":"(full health)","color":"gray"}]
$execute if score @s th_cur < @s th_max100 run bossbar set curses:heart_recovery_$(id) name [{"text":"Heart Recovery ","color":"#DC143C"},{"score":{"name":"@s","objective":"th_secs"},"color":"white"},{"text":"s / 60s","color":"gray"}]
