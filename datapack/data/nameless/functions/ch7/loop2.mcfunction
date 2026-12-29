execute as @e[type=item_display,tag=bz.portrait_a] run data modify entity @s item.tag.CustomModelData set value 12
execute as @e[type=item_display,tag=bz.portrait_b] run data modify entity @s item.tag.CustomModelData set value 13
execute in nameless:house run setblock 0 65 14 minecraft:air
execute in nameless:house run setblock 0 65 14 minecraft:dark_oak_wall_sign[facing=east]{front_text:{messages:['{"text":""}','{"text":"Room"}','{"text":""}','{"text":""}']}}
tellraw @a {"text":"The portraits… someone smudged one face on each of them.","color":"gray","italic":true}
