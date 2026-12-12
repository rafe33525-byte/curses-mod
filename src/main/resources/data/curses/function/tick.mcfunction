# Runs every tick (minecraft:tick tag).
# Players who just logged back in
execute as @a[scores={th_leave=1..}] at @s run function curses:internal/on_rejoin
# Ten Hearts (only players who selected it)
execute as @a[scores={th_active=1}] at @s run function curses:ten_hearts/tick
# FUTURE CURSES: add one line like the one above for each new curse.
