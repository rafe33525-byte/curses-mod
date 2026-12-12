# Macro: needs "id". Each player gets their own bar, so progress never mixes.
# (If the bar already exists, "add" just fails harmlessly and the rest still runs.)
$bossbar add curses:heart_recovery_$(id) {"text":"Heart Recovery","color":"#DC143C"}
$bossbar set curses:heart_recovery_$(id) max 1200
$bossbar set curses:heart_recovery_$(id) color red
$bossbar set curses:heart_recovery_$(id) style progress
$bossbar set curses:heart_recovery_$(id) players @s
$bossbar set curses:heart_recovery_$(id) visible true
