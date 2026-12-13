# Particles while crouching (more while actually healing)
particle minecraft:enchant ~ ~1 ~ 0.6 0.9 0.6 0.4 4 normal
particle minecraft:dust_color_transition{from_color:[1.0,0.42,0.52],to_color:[1.0,0.15,0.25],scale:1.0} ~ ~0.1 ~ 0.45 0.05 0.45 0 3 normal
execute if score @s th_focus matches 1.. run particle minecraft:dust_color_transition{from_color:[1.0,0.65,0.7],to_color:[1.0,0.25,0.35],scale:1.2} ~ ~1 ~ 0.3 0.8 0.3 0.05 4 normal
