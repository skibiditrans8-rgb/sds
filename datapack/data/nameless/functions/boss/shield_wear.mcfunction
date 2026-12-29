scoreboard players set #shm bz.var 0
scoreboard players set #sd bz.var 0
execute if entity @s[nbt={SelectedItem:{id:"minecraft:shield"}}] run scoreboard players set #shm bz.var 1
execute if score #shm bz.var matches 1 store result score #sd bz.var run data get entity @s SelectedItem.tag.Damage
execute if score #shm bz.var matches 0 store result score #sd bz.var run data get entity @s Inventory[{Slot:-106b}].tag.Damage
execute if score #sd bz.var matches 252.. run function nameless:boss/shield_break
execute unless score #sd bz.var matches 252.. if score #shm bz.var matches 1 run item modify entity @s weapon.mainhand nameless:shield_wear
execute unless score #sd bz.var matches 252.. if score #shm bz.var matches 0 run item modify entity @s weapon.offhand nameless:shield_wear
