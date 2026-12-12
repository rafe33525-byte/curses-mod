execute store result storage curses:ten_hearts beam.id int 1 run scoreboard players get @s th_id
scoreboard players set @s th_beamv 30
scoreboard players operation @s th_beamv -= @s th_charge
function curses:ten_hearts/beam_bar_update with storage curses:ten_hearts beam
