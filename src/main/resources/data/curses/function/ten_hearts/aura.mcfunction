# Little salmon-pink particles around the player, 5 times per second.
scoreboard players operation @s th_t1 = @s th_tick
scoreboard players operation @s th_t1 %= #4 th_const
execute if score @s th_t1 matches 0 run particle minecraft:dust{color:[1.0,0.42,0.52],scale:0.7} ~ ~1 ~ 0.35 0.7 0.35 0 3 normal
execute if score @s th_t1 matches 0 run particle minecraft:dust{color:[1.0,0.68,0.72],scale:0.5} ~ ~1 ~ 0.3 0.6 0.3 0 1 normal
