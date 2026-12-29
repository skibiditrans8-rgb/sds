scoreboard players set #peekok bz.var 0
function nameless:fx/busy
execute if score #busy bz.var matches 0 unless score #peek bz.var matches 1.. as @a[limit=1] at @s run function nameless:haunt/find
execute if score #peek bz.var matches 1.. run scoreboard players set #peekok bz.var 1
