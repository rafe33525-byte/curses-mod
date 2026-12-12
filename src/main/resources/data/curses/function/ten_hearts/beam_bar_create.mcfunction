# Macro: needs "id"
$bossbar add curses:beam_charge_$(id) {"text":"Cursed Beam","color":"light_purple"}
$bossbar set curses:beam_charge_$(id) max 60
$bossbar set curses:beam_charge_$(id) value 0
$bossbar set curses:beam_charge_$(id) color pink
$bossbar set curses:beam_charge_$(id) style notched_6
$bossbar set curses:beam_charge_$(id) players @s
$bossbar set curses:beam_charge_$(id) visible true
