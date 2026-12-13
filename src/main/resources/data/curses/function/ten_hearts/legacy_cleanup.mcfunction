# Older versions used boss bars. Remove them if they still exist (harmless if not).
execute store result storage curses:ten_hearts bar.id int 1 run scoreboard players get @s th_id
function curses:ten_hearts/bar_remove with storage curses:ten_hearts bar
function curses:ten_hearts/beam_bar_remove with storage curses:ten_hearts bar
