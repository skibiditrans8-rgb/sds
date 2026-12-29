scoreboard players remove #bAtk bz.var 1
scoreboard players remove #bDash bz.var 1
scoreboard players remove #bFire bz.var 1
scoreboard players remove #bLeap bz.var 1
scoreboard players remove #bScr bz.var 1
scoreboard players set @s bz.mode 2
scoreboard players set @s bz.hm 5
execute if score #bPh bz.var matches 1 unless entity @a[distance=..2.0] facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run function nameless:boss/fstep_b1
execute if score #bPh bz.var matches 2 unless entity @a[distance=..2.0] facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run function nameless:boss/fstep_b2
execute if score #bPh bz.var matches 3 unless entity @a[distance=..2.0] facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run function nameless:boss/fstep_b3
execute if entity @a[distance=..2.0] run scoreboard players set #moved bz.var 1
execute if score #moved bz.var matches 0 run scoreboard players add @s bz.id 1
execute if score #moved bz.var matches 1 run scoreboard players set @s bz.id 0
execute if score @s bz.id matches 45.. run function nameless:boss/unstick
execute if score #bSt bz.var matches 0 if score #bSm bz.var matches 0 if score #bHP bz.var matches ..300 run function nameless:boss/smash_pick
execute if score #bSt bz.var matches 0 if score #bSm bz.var matches 1 if score #bHP bz.var matches ..200 run function nameless:boss/smash_pick
execute if score #bSt bz.var matches 0 if score #bSm bz.var matches 2 if score #bHP bz.var matches ..100 run function nameless:boss/smash_pick
execute if score #bSt bz.var matches 0 if score #bAtk bz.var matches ..0 if entity @a[distance=..3.2] run function nameless:boss/swipe_start
execute if score #bSt bz.var matches 0 if score #bScr bz.var matches ..0 if entity @a[distance=4..26] run function nameless:boss/scr_start
execute if score #bSt bz.var matches 0 if score #bLeap bz.var matches ..0 if entity @a[distance=6..17] run function nameless:boss/leap_start
execute if score #bSt bz.var matches 0 if score #bPh bz.var matches 2.. if score #bDash bz.var matches ..0 if entity @a[distance=6..18] run function nameless:boss/dash_start
execute if score #bSt bz.var matches 0 if score #bFire bz.var matches ..0 if entity @a[distance=5..26] run function nameless:boss/fire_start
