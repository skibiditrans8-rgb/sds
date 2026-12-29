execute if score #bedDone bz.var matches 0 if score #chapter bz.state matches 4 as @a[limit=1] if data entity @s SleepingX run scoreboard players add #bedT bz.var 1
execute if score #bedDone bz.var matches 0 if score #chapter bz.state matches 6 as @a[limit=1] if data entity @s SleepingX run scoreboard players add #bedT bz.var 1
execute if score #bedDone bz.var matches 0 if score #bedT bz.var matches 45.. run function nameless:fx/bed_wake
execute if score #bedDone bz.var matches 1..60 run function nameless:fx/bed_seq
