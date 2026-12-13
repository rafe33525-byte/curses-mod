# --- crouch tracking: th_sneak goes up every tick you crouch; we reset it each tick ---
execute if score @s th_sneak matches 1.. run scoreboard players add @s th_crouch 1
execute unless score @s th_sneak matches 1.. run scoreboard players set @s th_crouch 0
scoreboard players set @s th_sneak 0
# --- can we heal? crouching, at least 1 full soul heart, missing health, no heal pending, no beam charging ---
scoreboard players set @s th_t1 0
execute if score @s th_crouch matches 1.. if score @s th_timer matches 900.. if score @s th_cur < @s th_max100 unless score @s th_allow matches 1.. unless score @s th_charge matches 1.. run scoreboard players set @s th_t1 1
execute if score @s th_t1 matches 1 run scoreboard players add @s th_focus 1
execute unless score @s th_t1 matches 1 run scoreboard players set @s th_focus 0
# particles only while healing is possible; otherwise it is normal crouching
execute if score @s th_t1 matches 1 run function curses:ten_hearts/focus_fx
# 30 ticks = 1.5 seconds of holding
execute if score @s th_focus matches 30.. run function curses:ten_hearts/heal
