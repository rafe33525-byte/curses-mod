# Runs every tick as and at each player who has Ten Hearts active.
function curses:ten_hearts/read_health
# Dead players: nothing to do until they respawn.
execute if score @s th_cur matches ..0 run return 0
execute if score @s th_deaths matches 1.. run function curses:ten_hearts/respawn
function curses:ten_hearts/read_max

# 1) Damage normalisation and healing block
execute if score @s th_cur < @s th_last run function curses:ten_hearts/on_damage
execute if score @s th_cur > @s th_last run function curses:ten_hearts/on_gain
execute if score @s th_allow matches 1.. run function curses:ten_hearts/allow_tick
scoreboard players operation @s th_last = @s th_cur

# 2) Once-per-second upkeep (hunger, max-health check)
scoreboard players add @s th_tick 1
execute if score @s th_tick matches 20.. run function curses:ten_hearts/upkeep
execute if score @s th_tick matches 10 run function curses:ten_hearts/feed

# 3) Soul hearts (only filled by damage you deal), crouch-heal, Heartbeat, scoreboards
execute if score @s th_nogain matches 1.. run function curses:ten_hearts/nogain
execute if score @s th_dealt matches 1.. run function curses:ten_hearts/soul_gain
function curses:ten_hearts/focus
execute unless score @s th_allow matches 1.. run function curses:ten_hearts/heartbeat
execute unless score @s th_allow matches 1.. run function curses:ten_hearts/expose

# 4) Cursed Beam (hold right-click with empty hands)
execute if entity @s[tag=curses_beam_hold] run scoreboard players set @s th_hold 4
tag @s remove curses_beam_hold
execute if entity @s[tag=curses_beam_request] run function curses:ten_hearts/beam_request
execute if score @s th_charge matches 1.. run function curses:ten_hearts/beam_charge

# 5) Can't move while healing or charging the beam
scoreboard players set @s th_t1 0
execute if score @s th_focus matches 1.. run scoreboard players set @s th_t1 1
execute if score @s th_charge matches 1.. run scoreboard players set @s th_t1 1
execute if score @s th_t1 matches 1 unless score @s th_frozen matches 1 run function curses:ten_hearts/freeze_on
execute unless score @s th_t1 matches 1 if score @s th_frozen matches 1 run function curses:ten_hearts/freeze_off

# 6) HUD (hearts above your health, beam bar over the XP bar)
function curses:ten_hearts/bar_tick
