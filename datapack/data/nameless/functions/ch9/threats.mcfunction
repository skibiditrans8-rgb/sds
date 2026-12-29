function nameless:ch9/safe_calc
execute store result score #aRoams bz.var if entity @e[type=armor_stand,tag=bz.rb,tag=bz.aroam]
scoreboard players remove #boT bz.var 1
execute if score #boT bz.var matches ..0 run function nameless:ch9/bo_next
execute if score #bo bz.var matches 2 unless entity @e[type=armor_stand,tag=bz.arun] run function nameless:ch9/bo_end
execute if score #bo bz.var matches 0 if score #pages bz.var matches ..3 if score #aRoams bz.var matches 0 run scoreboard players remove #roamT bz.var 1
execute if score #bo bz.var matches 0 if score #pages bz.var matches 4.. if score #aRoams bz.var matches ..1 run scoreboard players remove #roamT bz.var 1
execute if score #roamT bz.var matches ..0 run function nameless:ch9/roam_spawn
