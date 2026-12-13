# Works out how full each of the 9 hearts is (0-9 pixel rows) and stores one glyph per heart.
# 900 soul = 1 heart = 45 seconds. Each pixel row = 100 soul.
# heart 1
scoreboard players operation @s th_hv = @s th_timer
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
scoreboard players operation @s th_hv /= #100 th_const
execute if score @s th_hv matches 10.. run scoreboard players set @s th_hv 9
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.h1 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.h1 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.h1 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.h1 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.h1 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.h1 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.h1 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.h1 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.h1 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.h1 set value ""
# heart 2
scoreboard players operation @s th_hv = @s th_timer
scoreboard players remove @s th_hv 900
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
scoreboard players operation @s th_hv /= #100 th_const
execute if score @s th_hv matches 10.. run scoreboard players set @s th_hv 9
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.h2 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.h2 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.h2 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.h2 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.h2 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.h2 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.h2 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.h2 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.h2 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.h2 set value ""
# heart 3
scoreboard players operation @s th_hv = @s th_timer
scoreboard players remove @s th_hv 1800
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
scoreboard players operation @s th_hv /= #100 th_const
execute if score @s th_hv matches 10.. run scoreboard players set @s th_hv 9
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.h3 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.h3 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.h3 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.h3 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.h3 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.h3 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.h3 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.h3 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.h3 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.h3 set value ""
# heart 4
scoreboard players operation @s th_hv = @s th_timer
scoreboard players remove @s th_hv 2700
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
scoreboard players operation @s th_hv /= #100 th_const
execute if score @s th_hv matches 10.. run scoreboard players set @s th_hv 9
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.h4 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.h4 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.h4 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.h4 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.h4 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.h4 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.h4 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.h4 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.h4 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.h4 set value ""
# heart 5
scoreboard players operation @s th_hv = @s th_timer
scoreboard players remove @s th_hv 3600
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
scoreboard players operation @s th_hv /= #100 th_const
execute if score @s th_hv matches 10.. run scoreboard players set @s th_hv 9
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.h5 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.h5 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.h5 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.h5 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.h5 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.h5 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.h5 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.h5 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.h5 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.h5 set value ""
# heart 6
scoreboard players operation @s th_hv = @s th_timer
scoreboard players remove @s th_hv 4500
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
scoreboard players operation @s th_hv /= #100 th_const
execute if score @s th_hv matches 10.. run scoreboard players set @s th_hv 9
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.h6 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.h6 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.h6 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.h6 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.h6 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.h6 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.h6 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.h6 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.h6 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.h6 set value ""
# heart 7
scoreboard players operation @s th_hv = @s th_timer
scoreboard players remove @s th_hv 5400
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
scoreboard players operation @s th_hv /= #100 th_const
execute if score @s th_hv matches 10.. run scoreboard players set @s th_hv 9
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.h7 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.h7 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.h7 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.h7 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.h7 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.h7 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.h7 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.h7 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.h7 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.h7 set value ""
# heart 8
scoreboard players operation @s th_hv = @s th_timer
scoreboard players remove @s th_hv 6300
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
scoreboard players operation @s th_hv /= #100 th_const
execute if score @s th_hv matches 10.. run scoreboard players set @s th_hv 9
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.h8 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.h8 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.h8 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.h8 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.h8 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.h8 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.h8 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.h8 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.h8 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.h8 set value ""
# heart 9
scoreboard players operation @s th_hv = @s th_timer
scoreboard players remove @s th_hv 7200
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
scoreboard players operation @s th_hv /= #100 th_const
execute if score @s th_hv matches 10.. run scoreboard players set @s th_hv 9
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.h9 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.h9 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.h9 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.h9 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.h9 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.h9 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.h9 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.h9 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.h9 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.h9 set value ""
