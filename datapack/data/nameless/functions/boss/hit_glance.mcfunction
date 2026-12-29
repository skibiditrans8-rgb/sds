playsound nameless:boss.hit hostile @a ~ ~ ~ 0.8 1.7
particle minecraft:smoke ~ ~1.4 ~ 0.3 0.4 0.3 0.02 6 force
scoreboard players add #bGl bz.var 1
execute if score #bGl bz.var matches 6.. run function nameless:boss/gl_hint
