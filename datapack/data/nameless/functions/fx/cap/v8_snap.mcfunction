execute as @a[limit=1] at @s run function nameless:fx/cap/high
execute if score #high bz.var matches 1 run function nameless:fx/cap/rush
execute if score #high bz.var matches 0 run function nameless:fx/cap/v8_blink
