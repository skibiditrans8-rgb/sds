scoreboard players set #hCrit bz.var 0
execute store result score #hFall bz.var run data get entity @s FallDistance 100
execute store result score #hGnd bz.var run data get entity @s OnGround
execute if score #hFall bz.var matches 1.. if score #hGnd bz.var matches 0 unless predicate nameless:is_sprinting run scoreboard players set #hCrit bz.var 1
scoreboard players set #hBase bz.var 30
execute if data entity @s SelectedItem{id:"minecraft:wooden_sword"} run scoreboard players set #hBase bz.var 34
execute if data entity @s SelectedItem{id:"minecraft:wooden_axe"} run scoreboard players set #hBase bz.var 34
execute if data entity @s SelectedItem{id:"minecraft:golden_sword"} run scoreboard players set #hBase bz.var 34
execute if data entity @s SelectedItem{id:"minecraft:golden_axe"} run scoreboard players set #hBase bz.var 34
execute if data entity @s SelectedItem{id:"minecraft:stone_sword"} run scoreboard players set #hBase bz.var 38
execute if data entity @s SelectedItem{id:"minecraft:stone_axe"} run scoreboard players set #hBase bz.var 38
execute if data entity @s SelectedItem{id:"minecraft:iron_sword"} run scoreboard players set #hBase bz.var 44
execute if data entity @s SelectedItem{id:"minecraft:iron_axe"} run scoreboard players set #hBase bz.var 44
execute if data entity @s SelectedItem{id:"minecraft:diamond_sword"} run scoreboard players set #hBase bz.var 52
execute if data entity @s SelectedItem{id:"minecraft:diamond_axe"} run scoreboard players set #hBase bz.var 52
execute if data entity @s SelectedItem{id:"minecraft:netherite_sword"} run scoreboard players set #hBase bz.var 60
execute if data entity @s SelectedItem{id:"minecraft:netherite_axe"} run scoreboard players set #hBase bz.var 60
