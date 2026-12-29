execute as @e[type=armor_stand,tag=bz.rb,tag=bz.arun] run function nameless:rig/remove
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.aroam] run function nameless:rig/remove
scoreboard players set #bo bz.var 0
function nameless:ch9/scale_bo
scoreboard players add #boT bz.var 500
function nameless:ch9/scale_roam
scoreboard players add #roamT bz.var 400
