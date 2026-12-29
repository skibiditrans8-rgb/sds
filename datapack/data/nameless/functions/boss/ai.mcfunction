scoreboard players remove #bT bz.var 1
scoreboard players add #bFightT bz.var 1
scoreboard players remove #bBrCd bz.var 1
execute as @e[type=interaction,tag=bz.bhit,limit=1] run tp @s ~ ~ ~
execute if score #bSt bz.var matches 0 run function nameless:boss/s_chase
execute if score #bSt bz.var matches 1 run function nameless:boss/s_wind
execute if score #bSt bz.var matches 2 run function nameless:boss/s_recover
execute if score #bSt bz.var matches 3 run function nameless:boss/s_roar
execute if score #bSt bz.var matches 4 run function nameless:boss/s_dash
execute if score #bSt bz.var matches 5 run function nameless:boss/s_stun
execute if score #bSt bz.var matches 6 run function nameless:boss/s_rise
execute if score #bSt bz.var matches 7 run function nameless:boss/s_dead
execute if score #bSt bz.var matches 9 run function nameless:boss/s_smash
execute if score #bSt bz.var matches 12 run function nameless:boss/s_fire
execute if score #bSt bz.var matches 13 run function nameless:boss/s_leapw
execute if score #bSt bz.var matches 14 run function nameless:boss/s_leap
execute if score #bSt bz.var matches 15 run function nameless:boss/s_slam
execute if score #bSt bz.var matches 16 run function nameless:boss/s_scrw
execute if score #bSt bz.var matches 17 run function nameless:boss/s_scr
execute if score #bFightT bz.var matches 3600.. if score #bSt bz.var matches 0 run function nameless:boss/assist
