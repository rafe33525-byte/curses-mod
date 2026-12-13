tag @s remove curses_beam_request
# already charging
execute if score @s th_charge matches 1.. run return 0
# a heal is charging: can't start a beam
execute if score @s th_focus matches 1.. run return 0
# the beam costs 2 hearts, so you need more than 2 hearts left
execute if score @s th_cur matches ..400 run return run playsound minecraft:entity.villager.no player @s ~ ~ ~ 1 1
# 30 ticks = 1.5 seconds
scoreboard players set @s th_charge 30
scoreboard players set @s th_hold 4
scoreboard players set @s th_dirty 1
playsound minecraft:block.beacon.activate player @s ~ ~ ~ 1 1.6
