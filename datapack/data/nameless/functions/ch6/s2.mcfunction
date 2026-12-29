execute unless entity @a[predicate=nameless:in_overworld] run scoreboard players remove #t bz.state 1
execute if score #t bz.state matches 160 run tellraw @a {"text":"The rain has stopped. I think it… gave up.","color":"gray","italic":true}
execute if score #t bz.state matches 520 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:music.box_full hostile @s ^ ^1 ^-16 1.3 1.0
execute if score #t bz.state matches 640 run tellraw @a {"text":"That melody… someone wound it up. Right behind me.","color":"gray","italic":true}
execute if score #t bz.state matches 780 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:music.box_broken hostile @s ^ ^1 ^-3 1.4 1.0
execute if score #t bz.state matches 880 unless score #built_house bz.var matches 1 run scoreboard players set #t bz.state 870
execute if score #t bz.state matches 900 run stopsound @a hostile
execute if score #t bz.state matches 900 run function nameless:fx/capture_start
execute if score #t bz.state matches 900 run scoreboard players set #step bz.state 3
execute if score #t bz.state matches 900 run scoreboard players set #t bz.state 0
