# /function curses:ten_hearts   -> activates Ten Hearts for the player who runs it.
execute unless entity @s[type=minecraft:player] run return fail
execute if score @s th_active matches 1 run return run tellraw @s [{"text":"[Curses] ","color":"dark_red"},{"text":"Ten Hearts is already active.","color":"gray"}]
function curses:ten_hearts/enable
