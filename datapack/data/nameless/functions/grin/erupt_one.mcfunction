particle minecraft:explosion ~ ~0.5 ~ 0.3 0.3 0.3 0 2 force
particle minecraft:block minecraft:black_concrete ~ ~0.5 ~ 0.4 0.8 0.4 0 40 force
playsound minecraft:entity.evoker_fangs.attack hostile @a ~ ~ ~ 1.4 0.6
execute if entity @a[distance=..1.5] run function nameless:grin/erupt_hit
