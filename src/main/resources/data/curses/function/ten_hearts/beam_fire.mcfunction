scoreboard players set @s th_charge 0
execute store result storage curses:ten_hearts beam.id int 1 run scoreboard players get @s th_id
function curses:ten_hearts/beam_bar_remove with storage curses:ten_hearts beam
# the beam costs exactly 1 heart (2 health)
execute unless entity @s[gamemode=creative] run damage @s 2 minecraft:generic_kill
tag @s add curses_beam_self
playsound minecraft:entity.warden.sonic_boom player @a ~ ~ ~ 2 1
# 120 steps x 0.25 block = 30 blocks long
scoreboard players set #beam th_const 120
execute anchored eyes positioned ^ ^ ^ anchored feet run function curses:ten_hearts/beam_step
tag @s remove curses_beam_self
scoreboard players set @s th_dealt 0
scoreboard players set @s th_nogain 3
