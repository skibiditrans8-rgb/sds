scoreboard players set #dead bz.var 0
scoreboard players set #ambT bz.var 0
scoreboard players enable @a bz.help
function nameless:fx/unfreeze
execute if score #cap bz.var matches 1..8 run function nameless:fx/capture_restart
execute if score #chapter bz.state matches 12 if score #step bz.state matches 2 run function nameless:ch12/recover
execute if score #chapter bz.state matches 3 if score #indim bz.var matches 1 run function nameless:ch3/respawn
execute if score #chapter bz.state matches 5 if score #indim bz.var matches 1 run function nameless:ch5/respawn
execute if score #chapter bz.state matches 7 if score #indim bz.var matches 1 run function nameless:ch7/respawn
execute if score #chapter bz.state matches 9 if score #indim bz.var matches 1 run function nameless:ch9/respawn
execute if score #chapter bz.state matches 10 if score #indim bz.var matches 1 run function nameless:ch10/respawn
execute if score #chapter bz.state matches 13 if score #indim bz.var matches 1 run function nameless:ch13/respawn
