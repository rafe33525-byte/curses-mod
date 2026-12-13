# Remember the previous max health (x100) so disable can restore it.
execute store result score @s th_prevmax run attribute @s minecraft:max_health base get 100
execute unless score @s th_id matches 1.. run function curses:internal/assign_id
scoreboard players set @s th_active 1
tag @s add curses_ten_hearts
tag @s remove curses_beam_request
scoreboard players set @s th_charge 0
scoreboard players set @s th_timer 0
scoreboard players set @s th_dealt 0
scoreboard players set @s th_nogain 0
scoreboard players set @s th_sneak 0
scoreboard players set @s th_crouch 0
scoreboard players set @s th_focus 0
scoreboard players set @s th_allow 0
tag @s remove curses_allow_heal
scoreboard players set @s th_allowt 0
scoreboard players set @s th_heartbeat 0
scoreboard players set @s th_strength 0
scoreboard players set @s th_deaths 0
scoreboard players set @s th_tick 0
scoreboard players set @s th_dirty 1
# Exactly 10 hearts
attribute @s minecraft:max_health base set 20
effect give @s minecraft:saturation 1 19 true
function curses:ten_hearts/read_health
function curses:ten_hearts/read_max
scoreboard players operation @s th_last = @s th_cur
function curses:ten_hearts/expose
# Personal boss bar
execute store result storage curses:ten_hearts bar.id int 1 run scoreboard players get @s th_id
function curses:ten_hearts/bar_create with storage curses:ten_hearts bar
tellraw @s [{"text":"[Curses] ","color":"dark_red"},{"text":"Ten Hearts activated.","color":"gray"}]
