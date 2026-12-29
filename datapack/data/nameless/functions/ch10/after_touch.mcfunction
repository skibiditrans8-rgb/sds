execute as @e[type=armor_stand,tag=bz.rb,tag=bz.stalker] run function nameless:rig/remove
scoreboard players set #stT bz.var 160
scoreboard players set #light bz.var 1000
function nameless:ch10/checkpoint
tellraw @a {"text":"It caught you. The letters stay on the stones — keep the light alive.","color":"gray"}
