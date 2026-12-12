# Macro: needs "id". The bar value is the real heal timer (0-600 ticks).
$execute store result bossbar curses:heart_recovery_$(id) value run scoreboard players get @s th_timer
$execute if score @s th_cur >= @s th_max100 run bossbar set curses:heart_recovery_$(id) name [{"text":"Heart Recovery ","color":"#FF8CA3"},{"text":"(full health)","color":"gray"}]
$execute if score @s th_cur < @s th_max100 run bossbar set curses:heart_recovery_$(id) name [{"text":"Heart Recovery ","color":"#FF8CA3"},{"score":{"name":"@s","objective":"th_secs"},"color":"white"},{"text":"s / 15s","color":"gray"}]
