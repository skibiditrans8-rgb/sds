execute unless entity @e[type=marker,tag=bz.goal,distance=0..] unless score #sWhich bz.var matches 1.. run title @a actionbar {"text":"Head back up to the normal world, where you started.","color":"yellow"}
execute unless entity @e[type=marker,tag=bz.goal,distance=0..] if score #sWhich bz.var matches 1.. run title @a actionbar {"text":"The goal is still far away... give it a moment and try again.","color":"yellow"}
execute facing entity @e[type=marker,tag=bz.goal,limit=1] feet rotated ~ 0 run summon minecraft:marker ^ ^ ^1 {Tags:["bz.ent","bz.dirT"]}
execute rotated ~ 0 positioned ^ ^ ^1 if entity @e[type=marker,tag=bz.dirT,distance=..0.40] run title @s actionbar {"text":"Goal: ↑","color":"yellow"}
execute rotated ~45 0 positioned ^ ^ ^1 if entity @e[type=marker,tag=bz.dirT,distance=..0.40] run title @s actionbar {"text":"Goal: ↗","color":"yellow"}
execute rotated ~90 0 positioned ^ ^ ^1 if entity @e[type=marker,tag=bz.dirT,distance=..0.40] run title @s actionbar {"text":"Goal: →","color":"yellow"}
execute rotated ~135 0 positioned ^ ^ ^1 if entity @e[type=marker,tag=bz.dirT,distance=..0.40] run title @s actionbar {"text":"Goal: ↘","color":"yellow"}
execute rotated ~180 0 positioned ^ ^ ^1 if entity @e[type=marker,tag=bz.dirT,distance=..0.40] run title @s actionbar {"text":"Goal: ↓","color":"yellow"}
execute rotated ~-135 0 positioned ^ ^ ^1 if entity @e[type=marker,tag=bz.dirT,distance=..0.40] run title @s actionbar {"text":"Goal: ↙","color":"yellow"}
execute rotated ~-90 0 positioned ^ ^ ^1 if entity @e[type=marker,tag=bz.dirT,distance=..0.40] run title @s actionbar {"text":"Goal: ←","color":"yellow"}
execute rotated ~-45 0 positioned ^ ^ ^1 if entity @e[type=marker,tag=bz.dirT,distance=..0.40] run title @s actionbar {"text":"Goal: ↖","color":"yellow"}
kill @e[type=marker,tag=bz.dirT]
execute if entity @e[type=marker,tag=bz.goal,distance=0..15] run tellraw @s {"text":"The goal is very close (under 15 blocks). The arrow above the hotbar shows the direction.","color":"gray"}
execute if entity @e[type=marker,tag=bz.goal,distance=15..40] run tellraw @s {"text":"The goal is 15 to 40 blocks away. The arrow above the hotbar shows the direction.","color":"gray"}
execute if entity @e[type=marker,tag=bz.goal,distance=40..100] run tellraw @s {"text":"The goal is 40 to 100 blocks away. The arrow above the hotbar shows the direction.","color":"gray"}
execute if entity @e[type=marker,tag=bz.goal,distance=100..200] run tellraw @s {"text":"The goal is 100 to 200 blocks away. The arrow above the hotbar shows the direction.","color":"gray"}
execute if entity @e[type=marker,tag=bz.goal,distance=200..100000] run tellraw @s {"text":"The goal is more than 200 blocks away. The arrow above the hotbar shows the direction.","color":"gray"}
