scoreboard players set #cap bz.var 2
scoreboard players set #capT bz.var 0
scoreboard players set #jsdmg bz.var 0
function nameless:fx/jumpscare
function nameless:rig/remove
execute at @a[limit=1] run fill ~-1 ~1 ~-1 ~1 ~2 ~1 minecraft:air replace #minecraft:leaves
