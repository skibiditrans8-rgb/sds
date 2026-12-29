scoreboard players add #jsT bz.var 1
execute as @a[limit=1] at @s run function nameless:fx/js_seq
execute if score #jsT bz.var matches 260.. run function nameless:fx/js_end
execute unless score #jsv bz.var matches 1..7 run function nameless:fx/js_end
