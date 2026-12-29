scoreboard players set #look bz.var 0
execute anchored eyes positioned ^ ^ ^ run summon minecraft:marker ^ ^ ^1 {Tags:["bz.ent","bz.probe"]}
execute anchored eyes positioned ^ ^ ^ facing entity @e[tag=bz.look_target,limit=1] eyes positioned ^ ^ ^1 if entity @e[type=marker,tag=bz.probe,distance=..1.07] run scoreboard players set #look bz.var 1
kill @e[type=marker,tag=bz.probe]
