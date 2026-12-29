kill @e[type=armor_stand,tag=bz.chaser]
kill @e[type=armor_stand,tag=bz.runner]
scoreboard players set #heard bz.var 0
kill @e[type=marker,tag=bz.crumb]
scoreboard players set #crumbN bz.var 0
scoreboard players set #next bz.var 1
scoreboard players set #bang bz.var 0
function nameless:ch5/route_make
scoreboard players set #chaseT bz.var -35
