# Macro: needs "id" and h1..h9 (one heart glyph each). The bar itself is invisible; the title shows nine hearts.
$execute store result bossbar curses:heart_recovery_$(id) value run scoreboard players get @s th_timer
$bossbar set curses:heart_recovery_$(id) name {"text":"$(h1)$(h2)$(h3)$(h4)$(h5)$(h6)$(h7)$(h8)$(h9)","font":"curses:hearts"}
