# Health in half-hearts (rounded up)
scoreboard players operation @s th_health = @s th_cur
scoreboard players add @s th_health 99
scoreboard players operation @s th_health /= #100 th_const
# Max health in half-hearts
scoreboard players operation @s th_maxhealth = @s th_max100
scoreboard players operation @s th_maxhealth /= #100 th_const
# Timer in seconds, progress in percent (1200 ticks = 100%)
scoreboard players operation @s th_secs = @s th_timer
scoreboard players operation @s th_secs /= #20 th_const
scoreboard players operation @s th_progress = @s th_timer
scoreboard players operation @s th_progress /= #12 th_const
