# Low health: 3 hearts or less (6 hp = 600) -> Speed II + Weakness I
execute if score @s th_cur matches ..600 unless score @s th_heartbeat matches 1 run function curses:ten_hearts/heartbeat_on
execute unless score @s th_cur matches ..600 if score @s th_heartbeat matches 1 run function curses:ten_hearts/heartbeat_off
# High health: 8 hearts or more (16 hp = 1600) -> Strength I
execute if score @s th_cur matches 1600.. unless score @s th_strength matches 1 run function curses:ten_hearts/strength_on
execute unless score @s th_cur matches 1600.. if score @s th_strength matches 1 run function curses:ten_hearts/strength_off
