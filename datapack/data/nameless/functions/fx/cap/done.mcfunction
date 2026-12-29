scoreboard players set #cap bz.var 9
kill @e[type=armor_stand,tag=bz.capfig]
function nameless:fx/unfreeze
kill @e[type=item_display,tag=bz.eyesfar]
effect give @a minecraft:blindness 5 0 true
