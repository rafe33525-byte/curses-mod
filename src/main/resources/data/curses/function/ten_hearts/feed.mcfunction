# Top up hunger if it is not full (saturation effect is instant).
execute store result score @s th_t1 run data get entity @s foodLevel
execute if score @s th_t1 matches ..19 run effect give @s minecraft:saturation 1 4 true
