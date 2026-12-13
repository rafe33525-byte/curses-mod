# Player logged back in with Ten Hearts active.
function curses:ten_hearts/read_health
tag @s remove curses_beam_request
function curses:ten_hearts/beam_cancel
scoreboard players operation @s th_last = @s th_cur
scoreboard players set @s th_allow 0
tag @s remove curses_allow_heal
scoreboard players set @s th_allowt 0
scoreboard players set @s th_dirty 1
function curses:ten_hearts/legacy_cleanup
function curses:ten_hearts/freeze_off
