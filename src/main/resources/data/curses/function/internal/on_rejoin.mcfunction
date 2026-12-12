scoreboard players set @s th_leave 0
execute if score @s th_active matches 1 run function curses:ten_hearts/rejoin
