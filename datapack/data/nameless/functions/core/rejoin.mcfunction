scoreboard players set @s bz.leave 0
scoreboard players enable @s bz.help
scoreboard players set #ambT bz.var 0
function nameless:fx/js_stop
function nameless:fx/unfreeze
execute if score #chapter bz.state matches 12 if score #step bz.state matches 1 run scoreboard players set #rj12 bz.var 1
execute if score #pending bz.var matches 1.. run scoreboard players set #rjP bz.var 1
