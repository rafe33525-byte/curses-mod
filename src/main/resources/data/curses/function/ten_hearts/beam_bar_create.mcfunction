# Macro: needs "id"
$bossbar add curses:beam_charge_$(id) {"text":""}
$bossbar set curses:beam_charge_$(id) max 30
$bossbar set curses:beam_charge_$(id) value 0
$bossbar set curses:beam_charge_$(id) color yellow
$bossbar set curses:beam_charge_$(id) style notched_6
$bossbar set curses:beam_charge_$(id) players @s
$bossbar set curses:beam_charge_$(id) visible true
