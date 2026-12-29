execute unless entity @a[predicate=nameless:in_overworld] run scoreboard players remove #t bz.state 1
execute unless entity @e[type=armor_stand,tag=bz.watcher] run scoreboard players remove #wCool bz.var 1
execute if score #wCool bz.var matches ..0 if entity @a[predicate=nameless:in_overworld] run function nameless:ch2/watch
execute if score #sightings bz.var matches 1 unless score #said bz.var matches 1 run function nameless:ch2/said1
execute if score #sightings bz.var matches 2 unless score #said bz.var matches 2 run function nameless:ch2/said2
execute if score #sightings bz.var matches 3.. unless entity @e[type=armor_stand,tag=bz.watcher] run function nameless:ch2/to_calm
execute if score #t bz.state matches 9000.. run function nameless:ch2/to_calm
