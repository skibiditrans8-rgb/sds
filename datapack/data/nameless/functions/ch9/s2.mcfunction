execute unless entity @a[predicate=nameless:in_archive] run function nameless:ch9/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..40 run function nameless:ch9/respawn
function nameless:fx/keep_dark
execute unless entity @e[type=armor_stand,tag=bz.edmund_lv,tag=bz.rb] run function nameless:ch9/spawn_edmund
execute if score #mel bz.var matches 1.. run function nameless:ch9/melody_tick
function nameless:ch9/page_ping
function nameless:ch9/threats
function nameless:ch9/cp_update
function nameless:ch9/ambient
execute if score #pages bz.var matches 6.. run function nameless:ch9/pages_done
