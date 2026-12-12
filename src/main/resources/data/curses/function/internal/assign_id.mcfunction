# Gives the player a permanent unique number (used for their own boss bar).
scoreboard players add #next th_const 1
scoreboard players operation @s th_id = #next th_const
