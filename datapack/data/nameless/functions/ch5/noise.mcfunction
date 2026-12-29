scoreboard players remove #noise bz.var 1
execute if entity @a[predicate=nameless:is_sneaking] run scoreboard players remove #noise bz.var 1
execute if score @a[limit=1] bz.sprint > #sprintPrev bz.var run scoreboard players add #noise bz.var 3
execute if score @a[limit=1] bz.jump > #jumpPrev bz.var run scoreboard players add #noise bz.var 13
execute if score @a[limit=1] bz.walk > #walkPrev bz.var at @a[limit=1] if block ~ ~-0.2 ~ minecraft:gravel run scoreboard players add #noise bz.var 3
scoreboard players operation #walkPrev bz.var = @a[limit=1] bz.walk
scoreboard players operation #sprintPrev bz.var = @a[limit=1] bz.sprint
scoreboard players operation #jumpPrev bz.var = @a[limit=1] bz.jump
execute if score #noiseGrace bz.var matches 1.. run scoreboard players set #noise bz.var 0
execute if score #noiseGrace bz.var matches 1.. run scoreboard players remove #noiseGrace bz.var 1
execute if score #noise bz.var matches ..0 run scoreboard players set #noise bz.var 0
execute if score #noise bz.var matches ..30 run scoreboard players set #warned bz.var 0
execute if score #noise bz.var matches 55.. if score #warned bz.var matches 0 run function nameless:ch5/noise_warn
execute if score #noise bz.var matches 1.. run function nameless:ch5/meter
execute if score #noise bz.var matches 100.. run function nameless:ch5/heard
