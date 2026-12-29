scoreboard players set @s bz.mode 2
scoreboard players set @s bz.hm 5
execute if score #bPh bz.var matches 1 unless entity @e[type=marker,tag=bz.smk,distance=..2.7] facing entity @e[type=marker,tag=bz.smk,limit=1] feet rotated ~ 0 run function nameless:boss/fstep_b1
execute if score #bPh bz.var matches 2 unless entity @e[type=marker,tag=bz.smk,distance=..2.7] facing entity @e[type=marker,tag=bz.smk,limit=1] feet rotated ~ 0 run function nameless:boss/fstep_b2
execute if score #bPh bz.var matches 3 unless entity @e[type=marker,tag=bz.smk,distance=..2.7] facing entity @e[type=marker,tag=bz.smk,limit=1] feet rotated ~ 0 run function nameless:boss/fstep_b3
execute if entity @e[type=marker,tag=bz.smk,distance=..2.7] run function nameless:boss/smash_arrive
execute if score #bT bz.var matches ..0 run function nameless:boss/smash_arrive
