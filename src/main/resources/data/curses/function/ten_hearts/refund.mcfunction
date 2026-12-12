# Instant Health heals up to 32 hp; on_gain then trims it back down to th_allow.
scoreboard players operation @s th_allow = @s th_target
scoreboard players set @s th_allowt 10
tag @s add curses_allow_heal
effect give @s minecraft:instant_health 1 3 true
