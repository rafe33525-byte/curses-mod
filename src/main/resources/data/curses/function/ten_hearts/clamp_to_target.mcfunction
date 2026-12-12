# Lowers health to th_target (x100). Works by briefly capping max health, which can only ever lower health.
execute store result storage curses:ten_hearts tmp.hp double 0.01 run scoreboard players get @s th_target
function curses:ten_hearts/macro_clamp with storage curses:ten_hearts tmp
function curses:ten_hearts/read_health
