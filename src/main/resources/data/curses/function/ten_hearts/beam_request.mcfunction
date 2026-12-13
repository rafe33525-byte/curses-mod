tag @s remove curses_beam_request
# already charging
execute if score @s th_charge matches 1.. run return 0
# can't start a beam while a heal is charging
execute if score @s th_focus matches 1.. run return 0
# needs more than 1 heart left, because the beam costs 1 heart
execute if score @s th_cur matches ..200 run return run title @s actionbar {"text":"Not enough life for the Cursed Beam","color":"dark_red"}
# 30 ticks = 1.5 seconds
scoreboard players set @s th_charge 30
scoreboard players set @s th_hold 4
effect give @s minecraft:slowness 1 0 true
execute store result storage curses:ten_hearts beam.id int 1 run scoreboard players get @s th_id
function curses:ten_hearts/beam_bar_create with storage curses:ten_hearts beam
playsound minecraft:block.beacon.activate player @s ~ ~ ~ 1 1.6
