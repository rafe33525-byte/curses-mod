# Runs at each point along the beam (as the player who fired it).
particle minecraft:dust{color:[1.0,0.42,0.52],scale:1.2} ~ ~ ~ 0.08 0.08 0.08 0 8 force
particle minecraft:dust{color:[1.0,0.68,0.72],scale:0.8} ~ ~ ~ 0.03 0.03 0.03 0 5 force
# 14 damage (7 hearts) to everything near this point except the shooter
execute as @e[distance=..1.5,tag=!curses_beam_self] run damage @s 14 minecraft:magic by @a[tag=curses_beam_self,limit=1]
scoreboard players remove #beam th_const 1
# keep going through air; a solid block stops the beam
execute if score #beam th_const matches 1.. positioned ^ ^ ^0.25 if block ~ ~ ~ minecraft:air run function curses:ten_hearts/beam_step
execute if score #beam th_const matches 1.. positioned ^ ^ ^0.25 if block ~ ~ ~ minecraft:cave_air run function curses:ten_hearts/beam_step
