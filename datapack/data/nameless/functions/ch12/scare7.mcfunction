tellraw @a ["",{"text":"<"},{"text":"?????","color":"white","obfuscated":true},{"text":"> "},{"text":"i can see you"}]
execute as @a at @s rotated ~ 0 positioned ^ ^ ^-4 run playsound minecraft:block.sculk_sensor.clicking hostile @s ~ ~ ~ 1.2 0.5
schedule function nameless:ch12/corrupt2 60t
