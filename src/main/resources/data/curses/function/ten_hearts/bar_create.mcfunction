# Macro: needs "id". Each player gets their own bar, so progress never mixes.
# (If the bar already exists, "add" just fails harmlessly and the rest still runs.)
$bossbar add curses:heart_recovery_$(id) {"text":""}
$bossbar set curses:heart_recovery_$(id) max 300
$bossbar set curses:heart_recovery_$(id) color yellow
$bossbar set curses:heart_recovery_$(id) style notched_6
$bossbar set curses:heart_recovery_$(id) players @s
$bossbar set curses:heart_recovery_$(id) visible true
