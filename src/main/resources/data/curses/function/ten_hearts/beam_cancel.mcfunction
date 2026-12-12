scoreboard players set @s th_charge 0
execute store result storage curses:ten_hearts beam.id int 1 run scoreboard players get @s th_id
function curses:ten_hearts/beam_bar_remove with storage curses:ten_hearts beam
