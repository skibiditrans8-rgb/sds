scoreboard players set #cap bz.var 0
function nameless:fx/js_stop
scoreboard players set #ambT bz.var 0
stopsound @a ambient
scoreboard players set #scares bz.var 0
scoreboard players set #knockOn bz.var 0
scoreboard players set #knocks bz.var 0
scoreboard players set #noise bz.var 0
function nameless:fx/unfreeze
kill @e[type=armor_stand,tag=bz.fig,tag=!bz.keep]
kill @e[type=text_display,tag=bz.ghosttext]
kill @e[type=marker,tag=bz.crumb]
title @a clear
title @a reset
effect clear @a minecraft:darkness
effect clear @a minecraft:blindness
effect clear @a minecraft:slowness
kill @e[type=armor_stand,tag=bz.bedfig]
kill @e[type=armor_stand,tag=bz.peeker]
scoreboard players set #peek bz.var 0
kill @e[type=item_display,tag=bz.eyesfar]
scoreboard players set #circT bz.var 0
kill @e[type=armor_stand,tag=bz.watcher]
kill @e[type=armor_stand,tag=bz.behind]
kill @e[type=armor_stand,tag=bz.rush]
function nameless:fx/cap/cleanup
function nameless:ow/far_abort
function nameless:boss/clear
kill @e[type=armor_stand,tag=bz.m1watch]
kill @e[type=armor_stand,tag=bz.m1hunt]
kill @e[type=interaction,tag=bz.m1box]
scoreboard players set #tshow bz.var 0
kill @e[type=armor_stand,tag=bz.dop]
kill @e[type=item_display,tag=bz.kn]
bossbar remove nameless:grin
kill @e[type=block_display,tag=bz.frag]
