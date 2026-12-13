# Beam charge bar: 14 segments x 13 pixels = 182 pixels (same width as the XP bar).
scoreboard players set @s th_cols 31
scoreboard players operation @s th_cols -= @s th_charge
scoreboard players operation @s th_cols *= #182 th_const
scoreboard players operation @s th_cols /= #30 th_const
execute if score @s th_cols matches 183.. run scoreboard players set @s th_cols 182
# segment 1
scoreboard players operation @s th_hv = @s th_cols
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
execute if score @s th_hv matches 14.. run scoreboard players set @s th_hv 13
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.x1 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.x1 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.x1 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.x1 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.x1 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.x1 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.x1 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.x1 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.x1 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.x1 set value ""
execute if score @s th_hv matches 10 run data modify storage curses:ten_hearts bar.x1 set value ""
execute if score @s th_hv matches 11 run data modify storage curses:ten_hearts bar.x1 set value ""
execute if score @s th_hv matches 12 run data modify storage curses:ten_hearts bar.x1 set value ""
execute if score @s th_hv matches 13 run data modify storage curses:ten_hearts bar.x1 set value ""
# segment 2
scoreboard players operation @s th_hv = @s th_cols
scoreboard players remove @s th_hv 13
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
execute if score @s th_hv matches 14.. run scoreboard players set @s th_hv 13
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.x2 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.x2 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.x2 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.x2 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.x2 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.x2 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.x2 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.x2 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.x2 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.x2 set value ""
execute if score @s th_hv matches 10 run data modify storage curses:ten_hearts bar.x2 set value ""
execute if score @s th_hv matches 11 run data modify storage curses:ten_hearts bar.x2 set value ""
execute if score @s th_hv matches 12 run data modify storage curses:ten_hearts bar.x2 set value ""
execute if score @s th_hv matches 13 run data modify storage curses:ten_hearts bar.x2 set value ""
# segment 3
scoreboard players operation @s th_hv = @s th_cols
scoreboard players remove @s th_hv 26
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
execute if score @s th_hv matches 14.. run scoreboard players set @s th_hv 13
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.x3 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.x3 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.x3 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.x3 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.x3 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.x3 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.x3 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.x3 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.x3 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.x3 set value ""
execute if score @s th_hv matches 10 run data modify storage curses:ten_hearts bar.x3 set value ""
execute if score @s th_hv matches 11 run data modify storage curses:ten_hearts bar.x3 set value ""
execute if score @s th_hv matches 12 run data modify storage curses:ten_hearts bar.x3 set value ""
execute if score @s th_hv matches 13 run data modify storage curses:ten_hearts bar.x3 set value ""
# segment 4
scoreboard players operation @s th_hv = @s th_cols
scoreboard players remove @s th_hv 39
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
execute if score @s th_hv matches 14.. run scoreboard players set @s th_hv 13
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.x4 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.x4 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.x4 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.x4 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.x4 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.x4 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.x4 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.x4 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.x4 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.x4 set value ""
execute if score @s th_hv matches 10 run data modify storage curses:ten_hearts bar.x4 set value ""
execute if score @s th_hv matches 11 run data modify storage curses:ten_hearts bar.x4 set value ""
execute if score @s th_hv matches 12 run data modify storage curses:ten_hearts bar.x4 set value ""
execute if score @s th_hv matches 13 run data modify storage curses:ten_hearts bar.x4 set value ""
# segment 5
scoreboard players operation @s th_hv = @s th_cols
scoreboard players remove @s th_hv 52
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
execute if score @s th_hv matches 14.. run scoreboard players set @s th_hv 13
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.x5 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.x5 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.x5 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.x5 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.x5 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.x5 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.x5 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.x5 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.x5 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.x5 set value ""
execute if score @s th_hv matches 10 run data modify storage curses:ten_hearts bar.x5 set value ""
execute if score @s th_hv matches 11 run data modify storage curses:ten_hearts bar.x5 set value ""
execute if score @s th_hv matches 12 run data modify storage curses:ten_hearts bar.x5 set value ""
execute if score @s th_hv matches 13 run data modify storage curses:ten_hearts bar.x5 set value ""
# segment 6
scoreboard players operation @s th_hv = @s th_cols
scoreboard players remove @s th_hv 65
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
execute if score @s th_hv matches 14.. run scoreboard players set @s th_hv 13
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.x6 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.x6 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.x6 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.x6 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.x6 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.x6 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.x6 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.x6 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.x6 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.x6 set value ""
execute if score @s th_hv matches 10 run data modify storage curses:ten_hearts bar.x6 set value ""
execute if score @s th_hv matches 11 run data modify storage curses:ten_hearts bar.x6 set value ""
execute if score @s th_hv matches 12 run data modify storage curses:ten_hearts bar.x6 set value ""
execute if score @s th_hv matches 13 run data modify storage curses:ten_hearts bar.x6 set value ""
# segment 7
scoreboard players operation @s th_hv = @s th_cols
scoreboard players remove @s th_hv 78
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
execute if score @s th_hv matches 14.. run scoreboard players set @s th_hv 13
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.x7 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.x7 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.x7 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.x7 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.x7 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.x7 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.x7 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.x7 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.x7 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.x7 set value ""
execute if score @s th_hv matches 10 run data modify storage curses:ten_hearts bar.x7 set value ""
execute if score @s th_hv matches 11 run data modify storage curses:ten_hearts bar.x7 set value ""
execute if score @s th_hv matches 12 run data modify storage curses:ten_hearts bar.x7 set value ""
execute if score @s th_hv matches 13 run data modify storage curses:ten_hearts bar.x7 set value ""
# segment 8
scoreboard players operation @s th_hv = @s th_cols
scoreboard players remove @s th_hv 91
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
execute if score @s th_hv matches 14.. run scoreboard players set @s th_hv 13
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.x8 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.x8 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.x8 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.x8 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.x8 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.x8 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.x8 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.x8 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.x8 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.x8 set value ""
execute if score @s th_hv matches 10 run data modify storage curses:ten_hearts bar.x8 set value ""
execute if score @s th_hv matches 11 run data modify storage curses:ten_hearts bar.x8 set value ""
execute if score @s th_hv matches 12 run data modify storage curses:ten_hearts bar.x8 set value ""
execute if score @s th_hv matches 13 run data modify storage curses:ten_hearts bar.x8 set value ""
# segment 9
scoreboard players operation @s th_hv = @s th_cols
scoreboard players remove @s th_hv 104
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
execute if score @s th_hv matches 14.. run scoreboard players set @s th_hv 13
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.x9 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.x9 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.x9 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.x9 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.x9 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.x9 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.x9 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.x9 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.x9 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.x9 set value ""
execute if score @s th_hv matches 10 run data modify storage curses:ten_hearts bar.x9 set value ""
execute if score @s th_hv matches 11 run data modify storage curses:ten_hearts bar.x9 set value ""
execute if score @s th_hv matches 12 run data modify storage curses:ten_hearts bar.x9 set value ""
execute if score @s th_hv matches 13 run data modify storage curses:ten_hearts bar.x9 set value ""
# segment 10
scoreboard players operation @s th_hv = @s th_cols
scoreboard players remove @s th_hv 117
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
execute if score @s th_hv matches 14.. run scoreboard players set @s th_hv 13
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.x10 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.x10 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.x10 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.x10 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.x10 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.x10 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.x10 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.x10 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.x10 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.x10 set value ""
execute if score @s th_hv matches 10 run data modify storage curses:ten_hearts bar.x10 set value ""
execute if score @s th_hv matches 11 run data modify storage curses:ten_hearts bar.x10 set value ""
execute if score @s th_hv matches 12 run data modify storage curses:ten_hearts bar.x10 set value ""
execute if score @s th_hv matches 13 run data modify storage curses:ten_hearts bar.x10 set value ""
# segment 11
scoreboard players operation @s th_hv = @s th_cols
scoreboard players remove @s th_hv 130
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
execute if score @s th_hv matches 14.. run scoreboard players set @s th_hv 13
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.x11 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.x11 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.x11 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.x11 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.x11 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.x11 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.x11 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.x11 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.x11 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.x11 set value ""
execute if score @s th_hv matches 10 run data modify storage curses:ten_hearts bar.x11 set value ""
execute if score @s th_hv matches 11 run data modify storage curses:ten_hearts bar.x11 set value ""
execute if score @s th_hv matches 12 run data modify storage curses:ten_hearts bar.x11 set value ""
execute if score @s th_hv matches 13 run data modify storage curses:ten_hearts bar.x11 set value ""
# segment 12
scoreboard players operation @s th_hv = @s th_cols
scoreboard players remove @s th_hv 143
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
execute if score @s th_hv matches 14.. run scoreboard players set @s th_hv 13
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.x12 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.x12 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.x12 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.x12 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.x12 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.x12 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.x12 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.x12 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.x12 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.x12 set value ""
execute if score @s th_hv matches 10 run data modify storage curses:ten_hearts bar.x12 set value ""
execute if score @s th_hv matches 11 run data modify storage curses:ten_hearts bar.x12 set value ""
execute if score @s th_hv matches 12 run data modify storage curses:ten_hearts bar.x12 set value ""
execute if score @s th_hv matches 13 run data modify storage curses:ten_hearts bar.x12 set value ""
# segment 13
scoreboard players operation @s th_hv = @s th_cols
scoreboard players remove @s th_hv 156
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
execute if score @s th_hv matches 14.. run scoreboard players set @s th_hv 13
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.x13 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.x13 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.x13 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.x13 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.x13 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.x13 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.x13 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.x13 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.x13 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.x13 set value ""
execute if score @s th_hv matches 10 run data modify storage curses:ten_hearts bar.x13 set value ""
execute if score @s th_hv matches 11 run data modify storage curses:ten_hearts bar.x13 set value ""
execute if score @s th_hv matches 12 run data modify storage curses:ten_hearts bar.x13 set value ""
execute if score @s th_hv matches 13 run data modify storage curses:ten_hearts bar.x13 set value ""
# segment 14
scoreboard players operation @s th_hv = @s th_cols
scoreboard players remove @s th_hv 169
execute if score @s th_hv matches ..-1 run scoreboard players set @s th_hv 0
execute if score @s th_hv matches 14.. run scoreboard players set @s th_hv 13
execute if score @s th_hv matches 0 run data modify storage curses:ten_hearts bar.x14 set value ""
execute if score @s th_hv matches 1 run data modify storage curses:ten_hearts bar.x14 set value ""
execute if score @s th_hv matches 2 run data modify storage curses:ten_hearts bar.x14 set value ""
execute if score @s th_hv matches 3 run data modify storage curses:ten_hearts bar.x14 set value ""
execute if score @s th_hv matches 4 run data modify storage curses:ten_hearts bar.x14 set value ""
execute if score @s th_hv matches 5 run data modify storage curses:ten_hearts bar.x14 set value ""
execute if score @s th_hv matches 6 run data modify storage curses:ten_hearts bar.x14 set value ""
execute if score @s th_hv matches 7 run data modify storage curses:ten_hearts bar.x14 set value ""
execute if score @s th_hv matches 8 run data modify storage curses:ten_hearts bar.x14 set value ""
execute if score @s th_hv matches 9 run data modify storage curses:ten_hearts bar.x14 set value ""
execute if score @s th_hv matches 10 run data modify storage curses:ten_hearts bar.x14 set value ""
execute if score @s th_hv matches 11 run data modify storage curses:ten_hearts bar.x14 set value ""
execute if score @s th_hv matches 12 run data modify storage curses:ten_hearts bar.x14 set value ""
execute if score @s th_hv matches 13 run data modify storage curses:ten_hearts bar.x14 set value ""
