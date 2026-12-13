scoreboard players set @s th_active 0
tag @s remove curses_ten_hearts
tag @s remove curses_beam_request
execute if score @s th_charge matches 1.. run function curses:ten_hearts/beam_cancel
scoreboard players set @s th_charge 0
execute if score @s th_heartbeat matches 1 run function curses:ten_hearts/heartbeat_off
execute if score @s th_strength matches 1 run function curses:ten_hearts/strength_off
# Restore the previous max health
execute unless score @s th_prevmax matches 1.. run scoreboard players set @s th_prevmax 2000
execute store result storage curses:ten_hearts tmp.hp double 0.01 run scoreboard players get @s th_prevmax
function curses:ten_hearts/macro_set_base with storage curses:ten_hearts tmp
# Remove the boss bar
execute store result storage curses:ten_hearts bar.id int 1 run scoreboard players get @s th_id
function curses:ten_hearts/bar_remove with storage curses:ten_hearts bar
# Clear state and exposed scoreboards
scoreboard players set @s th_timer 0
scoreboard players set @s th_ready 0
scoreboard players set @s th_secs 0
scoreboard players set @s th_progress 0
scoreboard players set @s th_health 0
scoreboard players set @s th_maxhealth 0
scoreboard players set @s th_heartbeat 0
scoreboard players set @s th_strength 0
scoreboard players set @s th_allow 0
tag @s remove curses_allow_heal
scoreboard players set @s th_allowt 0
tellraw @s [{"text":"[Curses] ","color":"dark_red"},{"text":"Ten Hearts removed.","color":"gray"}]
