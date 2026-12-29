execute unless entity @a[predicate=nameless:in_overworld] run scoreboard players remove #t bz.state 1
execute if score #t bz.state matches 1200 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.knock_stone hostile @s ^6 ^ ^-18 2.0 0.9
execute if score #t bz.state matches 1300 run tellraw @a {"text":"…Did someone just knock?","color":"gray","italic":true}
execute if score #t bz.state matches 2400 run execute as @a[limit=1] at @s rotated ~ 0 run function nameless:fx/foot9
execute if score #t bz.state matches 3000 run function nameless:haunt/peek
execute if score #t bz.state matches 3500 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:music.box_fragment hostile @s ^-12 ^2 ^6 1.8 1.0
execute if score #t bz.state matches 3660 run tellraw @a {"text":"A music box? Out here?…","color":"gray","italic":true}
execute if score #t bz.state matches 4500 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.whisper hostile @s ^1.5 ^1.6 ^-1 0.8 0.85
execute if score #t bz.state matches 4500 run effect give @a minecraft:darkness 3 0 true
execute if score #t bz.state matches 5300 run weather rain 2400
execute if score #t bz.state matches 5300 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.moan hostile @s ^20 ^4 ^-8 2.0 0.8
execute if score #t bz.state matches 6000.. run function nameless:ch2/start
