# Runs at each point along the beam (as the player who fired it).
particle minecraft:dust{color:[1.0,0.55,0.64],scale:1.6} ~ ~ ~ 0.06 0.06 0.06 0 3 force
particle minecraft:dust{color:[1.0,0.78,0.83],scale:0.9} ~ ~ ~ 0.02 0.02 0.02 0 2 force
# 14 damage (7 hearts) to everything near this point except the shooter
execute as @e[distance=..1.5,tag=!curses_beam_self] run damage @s 14 minecraft:magic by @a[tag=curses_beam_self,limit=1]
scoreboard players remove #beam th_const 1
# keep going through air; a solid block stops the beam
execute if score #beam th_const matches 1.. positioned ^ ^ ^0.5 if block ~ ~ ~ minecraft:air run function curses:ten_hearts/beam_step
execute if score #beam th_const matches 1.. positioned ^ ^ ^0.5 if block ~ ~ ~ minecraft:cave_air run function curses:ten_hearts/beam_step
