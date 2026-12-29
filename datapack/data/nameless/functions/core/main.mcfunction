execute unless score #chapter bz.state matches 0.. run function nameless:core/init
execute as @a unless score @s bz.joined matches 1 run function nameless:core/join
execute as @a[scores={bz.leave=1..}] run function nameless:core/rejoin
execute as @a[scores={bz.deaths=1..}] run function nameless:core/died
execute if score #dead bz.var matches 1 if entity @e[type=player] run function nameless:core/respawned
execute as @a[scores={bz.help=1..}] at @s run function nameless:help/use
execute as @a[tag=!bz.sneaking,predicate=nameless:is_sneaking] at @s run function nameless:core/sneak_press
tag @a[tag=bz.sneaking,predicate=!nameless:is_sneaking] remove bz.sneaking
execute if entity @e[type=player] unless score #dead bz.var matches 1 run function nameless:core/run
