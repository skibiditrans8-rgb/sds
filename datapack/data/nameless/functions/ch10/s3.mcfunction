execute unless entity @a[predicate=nameless:in_threshold] run function nameless:ch10/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch10/respawn
execute if score #t bz.state matches 2 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.stalker] run function nameless:rig/remove
execute if score #t bz.state matches 2 run scoreboard players set #amb bz.var 0
execute if score #t bz.state matches 2 run stopsound @a
execute if score #t bz.state matches 2 run function nameless:ch10/lamp_on
execute if score #t bz.state matches 2 run execute as @a at @s run playsound nameless:world.memory player @s ~ ~ ~ 1.0 0.8
execute if score #t bz.state matches 2 run execute in nameless:threshold run particle minecraft:soul_fire_flame 0.5 66.5 7.0 5 0.4 1.2 0.01 120 force
execute if score #t bz.state matches 70 run tellraw @a {"text":"Silence. The name stands on the stones.","color":"gray","italic":true}
execute if score #t bz.state matches 160 run execute if score #bRetry bz.var matches 0 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“Now… knock. Three times. I promised him that, and I have nothing left to knock with.”","color":"aqua"}]
execute if score #t bz.state matches 160 run execute if score #bRetry bz.var matches 1 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“Again. He waits for the knock — three times, one after another.”","color":"aqua"}]
execute if score #t bz.state matches 170 run scoreboard players set #knockOn bz.var 1
execute if score #t bz.state matches 170 run scoreboard players set #knocks bz.var 0
execute if score #t bz.state matches 170 run title @a actionbar {"text":"Crouch 3 times (Shift), one after another","color":"yellow"}
execute if score #t bz.state matches 171.. if score #knocks bz.var matches 3.. run function nameless:ch10/knocked
execute if score #t bz.state matches 500.. run scoreboard players set #t bz.state 169
