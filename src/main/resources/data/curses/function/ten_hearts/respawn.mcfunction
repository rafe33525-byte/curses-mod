# Player died and has respawned: start clean.
scoreboard players set @s th_deaths 0
function curses:ten_hearts/freeze_off
tag @s remove curses_beam_request
function curses:ten_hearts/beam_cancel
attribute @s minecraft:max_health base set 20
function curses:ten_hearts/read_health
scoreboard players operation @s th_last = @s th_cur
scoreboard players set @s th_allow 0
tag @s remove curses_allow_heal
scoreboard players set @s th_allowt 0
scoreboard players set @s th_heartbeat 0
scoreboard players set @s th_strength 0
scoreboard players set @s th_dirty 1
