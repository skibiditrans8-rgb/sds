execute unless entity @a[predicate=nameless:in_collapse] run function nameless:ch5/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch5/respawn
function nameless:ch5/drips
execute unless score #heard bz.var matches 1.. run function nameless:ch5/noise
execute unless score #heard bz.var matches 1.. run function nameless:ch5/trail_tick
execute if score #heard bz.var matches 1.. run function nameless:ch5/heard_tick
execute if score #zoneN bz.var matches 0 in nameless:collapse if entity @a[x=-1,y=63,z=33,dx=2,dy=3,dz=2] run function nameless:ch5/zone_n
execute if score #zoneH bz.var matches 0 in nameless:collapse if entity @a[x=-10,y=63,z=44,dx=20,dy=3,dz=2] run function nameless:ch5/zone_h
execute if score #ds bz.var matches 1.. run scoreboard players remove #ds bz.var 1
execute if score #ds bz.var matches 1 run function nameless:ch5/late_scare
execute if score #t bz.state matches 1800.. run function nameless:ch5/remind_winch
