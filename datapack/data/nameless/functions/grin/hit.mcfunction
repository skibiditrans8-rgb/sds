execute as @a[limit=1] run function nameless:boss/hit_read
data remove entity @s attack
scoreboard players set #imm bz.var 1
execute if score #gSt bz.var matches 1..9 run scoreboard players set #imm bz.var 0
execute if score #gSt bz.var matches 11 run scoreboard players set #imm bz.var 0
execute if score #gShard bz.var matches 1.. run scoreboard players set #imm bz.var 1
execute if score #gShard bz.var matches 1.. run title @a actionbar {"text":"The faces protect it. Break them!","color":"light_purple"}
execute if score #imm bz.var matches 1 run playsound minecraft:block.netherite_block.hit hostile @a ~ ~2 ~ 1.4 0.6
execute if score #imm bz.var matches 0 run function nameless:grin/damage
scoreboard players set #gSince bz.var 0
