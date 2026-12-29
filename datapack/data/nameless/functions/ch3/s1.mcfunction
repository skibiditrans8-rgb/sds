execute unless entity @a[predicate=nameless:in_mistwood] run function nameless:ch3/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch3/respawn
function nameless:fx/keep_dark
execute if score #t bz.state matches 20 run title @a times 5 80 30
execute if score #t bz.state matches 20 run title @a subtitle {"text":"remember me","color":"gray","italic":true}
execute if score #t bz.state matches 20 run title @a title {"text":"NAMELESS","color":"dark_red"}
execute if score #t bz.state matches 20 run execute as @a at @s run playsound nameless:music.title record @s ~ ~ ~ 1.0 1.0
execute if score #t bz.state matches 160 run title @a times 20 70 30
execute if score #t bz.state matches 160 run title @a subtitle {"text":"Chapter I","color":"dark_gray","italic":true}
execute if score #t bz.state matches 160 run title @a title {"text":"The Mist That Remembers","color":"white"}
execute if score #t bz.state matches 290 run tellraw @a {"text":"This is not a forest. It looks like… someone's memory of a forest.","color":"gray","italic":true}
execute if score #t bz.state matches 360 run tellraw @a {"text":"Goal: light the 3 Memory Lanterns (right-click the lantern posts).","color":"yellow"}
execute if score #t bz.state matches 370.. run scoreboard players set #step bz.state 2
execute if score #t bz.state matches 370.. run scoreboard players set #t bz.state 0
