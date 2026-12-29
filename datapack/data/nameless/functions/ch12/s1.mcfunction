execute if score #rj12 bz.var matches 0 if score #t bz.state matches 1200.. run scoreboard players set #rj12 bz.var 1
execute if score #rj12 bz.var matches 1 run scoreboard players add #a12 bz.var 1
execute if score #a12 bz.var matches 1 run function nameless:ch12/arrive
execute if score #a12 bz.var matches 40 as @a at @s run playsound nameless:nameless.breath hostile @s ~ ~ ~ 1 0.5
execute if score #a12 bz.var matches 70 as @a at @s run playsound minecraft:entity.elder_guardian.curse hostile @s ~ ~ ~ 0.6 0.5
execute if score #a12 bz.var matches 100 run scoreboard players set #tleft bz.var 72000
execute if score #a12 bz.var matches 100 run scoreboard players set #tshow bz.var 1
execute if score #a12 bz.var matches 100 as @a at @s run playsound minecraft:block.bell.resonate master @s ~ ~ ~ 1 0.5
execute if score #a12 bz.var matches 160 as @a at @s run playsound nameless:glitch.error master @s ~ ~ ~ 0.8 0.6
execute if score #a12 bz.var matches 232 run function nameless:ch12/begin
