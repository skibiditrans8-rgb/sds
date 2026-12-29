execute if score #sWhich bz.var matches 1 as @a[limit=1] at @s if predicate nameless:in_overworld run function nameless:ch2/find_camp_near
execute if score #sWhich bz.var matches 2 as @a[limit=1] at @s if predicate nameless:in_overworld run function nameless:ch8/find_door_near
kill @e[type=marker,tag=bz.sorigin]
scoreboard players set #sWhich bz.var 0
