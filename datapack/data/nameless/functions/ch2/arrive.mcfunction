scoreboard players set #step bz.state 2
scoreboard players set #t bz.state 0
tellraw @a {"text":"An abandoned camp. And the fire is still burning.","color":"gray","italic":true}
execute as @a at @s run playsound nameless:music.box_fragment record @s ~ ~ ~ 0.5 1.0
tellraw @a {"text":"Goal: examine the lectern with the note and the broken lantern (right-click).","color":"yellow"}
