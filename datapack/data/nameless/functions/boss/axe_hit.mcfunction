execute at @e[type=armor_stand,tag=bz.rb,tag=bz.boss,limit=1] run summon minecraft:zombie ~ ~-30 ~ {Tags:["bz.ent","bz.axer"],NoAI:1b,Silent:1b,Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",HandItems:[{id:"minecraft:iron_axe",Count:1b},{}],HandDropChances:[0.0f,0.0f],ActiveEffects:[{Id:14,Amplifier:0b,Duration:200,ShowParticles:0b}]}
damage @s 1 nameless:axe by @e[type=zombie,tag=bz.axer,limit=1]
execute as @e[type=zombie,tag=bz.axer] at @s run tp @s ~ -500 ~
kill @e[type=zombie,tag=bz.axer]
