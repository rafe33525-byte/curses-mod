scoreboard players set @s th_charge 0
scoreboard players set @s th_dirty 1
# the beam costs exactly 2 hearts (4 health)
execute unless entity @s[gamemode=creative] run damage @s 4 minecraft:generic_kill
# the cost is not a "hit": tell the damage code the new health is normal
function curses:ten_hearts/read_health
scoreboard players operation @s th_last = @s th_cur
tag @s add curses_beam_self
playsound minecraft:entity.warden.sonic_boom player @a ~ ~ ~ 2 1
# 400 steps x 0.25 block = 100 blocks long
scoreboard players set #beam th_const 400
execute anchored eyes positioned ^ ^ ^ anchored feet run function curses:ten_hearts/beam_step
tag @s remove curses_beam_self
scoreboard players set @s th_dealt 0
scoreboard players set @s th_nogain 3
