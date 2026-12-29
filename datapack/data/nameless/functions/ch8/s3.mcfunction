execute if score #t bz.state matches 30 run function nameless:fig/spawn_behind
execute if score #t bz.state matches 30 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.breath hostile @s ^ ^1.6 ^-1.2 1.0 1.0
execute if score #t bz.state matches 2.. at @e[type=marker,tag=bz.door] if block ~ ~ ~ minecraft:dark_oak_door[open=true] if entity @a[distance=..0.75] if score #built_archive bz.var matches 1 run function nameless:ch8/enter
execute if score #t bz.state matches 600.. run function nameless:ch8/back_to_wait
