# Macro: needs "id". The bar value is the real heal timer (0-8100 ticks). No title, same look as the beam bar.
$execute store result bossbar curses:heart_recovery_$(id) value run scoreboard players get @s th_timer
