execute if score #mild bz.var matches 1 run scoreboard players operation #hitdmg bz.var /= #c2 bz.var
scoreboard players set #blk bz.var 0
execute as @a[limit=1] at @s run function nameless:grin/hurt_who
scoreboard players set #hitdmg bz.var 0
