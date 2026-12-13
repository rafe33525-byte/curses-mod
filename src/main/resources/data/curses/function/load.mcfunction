# Runs on world load and on /reload. Safe to repeat: existing objectives and scores are kept.

# ---- Ten Hearts: public objectives (documented in the README) ----
scoreboard objectives add th_active dummy "Ten Hearts: Active"
scoreboard objectives add th_health dummy "Ten Hearts: Health (half-hearts)"
scoreboard objectives add th_maxhealth dummy "Ten Hearts: Max Health (half-hearts)"
scoreboard objectives add th_timer dummy "Ten Hearts: Soul Bar (ticks, 0-8100)"
scoreboard objectives add th_secs dummy "Ten Hearts: Soul Bar (seconds, 0-405)"
scoreboard objectives add th_progress dummy "Ten Hearts: Soul Bar (%)"
scoreboard objectives add th_ready dummy "Ten Hearts: Hearts Ready To Heal (0-9)"
scoreboard objectives add th_heartbeat dummy "Ten Hearts: Heartbeat Active (3 hearts or less)"
scoreboard objectives add th_strength dummy "Ten Hearts: Strength Active (8 hearts or more)"

# ---- Ten Hearts: internal objectives (not meant to be read) ----
scoreboard objectives add th_cur dummy
scoreboard objectives add th_max100 dummy
scoreboard objectives add th_last dummy
scoreboard objectives add th_target dummy
scoreboard objectives add th_allow dummy
scoreboard objectives add th_allowt dummy
scoreboard objectives add th_prevmax dummy
scoreboard objectives add th_id dummy
scoreboard objectives add th_tick dummy
scoreboard objectives add th_dirty dummy
scoreboard objectives add th_t1 dummy
scoreboard objectives add th_charge dummy
scoreboard objectives add th_crouch dummy
scoreboard objectives add th_nogain dummy
scoreboard objectives add th_hv dummy
scoreboard objectives add th_frozen dummy
scoreboard objectives add th_cols dummy
scoreboard objectives add th_armor dummy
scoreboard objectives add th_focus dummy
scoreboard objectives add th_dealt minecraft.custom:minecraft.damage_dealt
scoreboard objectives add th_sneak minecraft.custom:minecraft.sneak_time
scoreboard objectives add th_hold dummy
scoreboard objectives add th_beamv dummy
scoreboard objectives add th_deaths deathCount
scoreboard objectives add th_leave minecraft.custom:minecraft.leave_game

# ---- constants ----
scoreboard objectives add th_const dummy
scoreboard players set #2 th_const 2
scoreboard players set #3 th_const 3
scoreboard players set #4 th_const 4
scoreboard players set #30 th_const 30
scoreboard players set #45 th_const 45
scoreboard players set #182 th_const 182
scoreboard players set #81 th_const 81
scoreboard players set #900 th_const 900
scoreboard players set #6 th_const 6
scoreboard players set #20 th_const 20
scoreboard players set #100 th_const 100
execute unless score #next th_const matches 0.. run scoreboard players set #next th_const 0
