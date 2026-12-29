execute as @a at @s run playsound nameless:world.page player @s ~ ~ ~ 0.7 0.85
tellraw @a {"text":"✎ A map of the mine","color":"gold"}
tellraw @a {"text":"One shaft is circled in red. In shaky handwriting: “I should have gone back.”","color":"gray","italic":true}
execute as @a at @s run playsound nameless:nameless.moan hostile @s ~ ~ ~ 0.5 0.7
