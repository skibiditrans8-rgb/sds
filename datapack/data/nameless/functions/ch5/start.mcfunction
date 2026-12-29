scoreboard players set #chapter bz.state 5
scoreboard players set #step bz.state 0
scoreboard players set #t bz.state 0
function nameless:core/clear_fx
scoreboard players set #amb bz.var 0
function nameless:levels/collapse/prepare
scoreboard players set #cp bz.var 0
effect give @a minecraft:blindness 8 0 true
scoreboard players set #gears bz.var 0
scoreboard players set #gear1 bz.var 0
scoreboard players set #gear2 bz.var 0
scoreboard players set #gear3 bz.var 0
scoreboard players set #noise bz.var 0
scoreboard players set #noiseGrace bz.var 100
scoreboard players set #warned bz.var 0
scoreboard players set #zoneN bz.var 0
scoreboard players set #zoneH bz.var 0
scoreboard players set #ds bz.var 0
scoreboard players set #chaseT bz.var 0
scoreboard players set #heard bz.var 0
scoreboard players set #heardT bz.var 0
scoreboard players set #crumbN bz.var 0
scoreboard players set #bang bz.var 0
kill @e[type=armor_stand,tag=bz.chaser]
kill @e[type=marker,tag=bz.crumb]
