# Player logged back in with Ten Hearts active.
function curses:ten_hearts/read_health
tag @s remove curses_beam_request
function curses:ten_hearts/beam_cancel
scoreboard players operation @s th_last = @s th_cur
scoreboard players set @s th_allow 0
tag @s remove curses_allow_heal
scoreboard players set @s th_allowt 0
scoreboard players set @s th_dirty 1
execute store result storage curses:ten_hearts bar.id int 1 run scoreboard players get @s th_id
function curses:ten_hearts/bar_create with storage curses:ten_hearts bar
