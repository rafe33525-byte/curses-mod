scoreboard players set @s th_tick 0
# Keep base max health at exactly 10 hearts
execute store result score @s th_t1 run attribute @s minecraft:max_health base get 100
execute unless score @s th_t1 matches 2000 run attribute @s minecraft:max_health base set 20
# Hunger: top up food if it dropped
execute store result score @s th_t1 run data get entity @s foodLevel
execute if score @s th_t1 matches ..19 run effect give @s minecraft:saturation 1 0 true
