scoreboard players set @s bz.wp 1
scoreboard players set #mod bz.var 2
function nameless:util/rng
execute if score #rng bz.var matches 0 facing entity @a[limit=1,sort=nearest] feet rotated ~32 0 run tp @s ~ ~ ~ ~ 0
execute if score #rng bz.var matches 1 facing entity @a[limit=1,sort=nearest] feet rotated ~-32 0 run tp @s ~ ~ ~ ~ 0
playsound nameless:nameless.growl hostile @a ~ ~ ~ 2.5 1.25
particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.04 14 force
tellraw @a {"text":"Something just tore past me, close enough to touch. The light held it back.","color":"gray","italic":true}
