# /function curses:none   -> switches off every curse for the player who runs it.
execute unless entity @s[type=minecraft:player] run return fail
# FUTURE CURSES: add one line per curse here, in the same style.
execute if score @s th_active matches 1 run function curses:ten_hearts/disable
tellraw @s [{"text":"[Curses] ","color":"dark_red"},{"text":"No curse is active.","color":"gray"}]
