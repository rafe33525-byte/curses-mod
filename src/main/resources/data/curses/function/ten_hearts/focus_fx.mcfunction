# Enchanting-table style particles while crouching (more while a heal is charging)
particle minecraft:enchant ~ ~1 ~ 0.6 0.9 0.6 0.4 4 normal
execute if score @s th_focus matches 1.. run particle minecraft:enchant ~ ~1 ~ 0.6 0.9 0.6 0.5 6 normal
