scoreboard players set #cLant bz.var 1
tellraw @a {"text":"Someone once carved a name under this lantern. Someone else scratched it out.","color":"gray","italic":true}
tellraw @a {"text":"Only the first letter survived.","color":"gray","italic":true}
tellraw @a ["",{"text":"✦ Recovered letter of the name ","color":"aqua"},{"text":"(1/6): ","color":"gray"},{"text":"J","color":"gold","bold":true}]
execute as @a at @s run playsound nameless:world.memory player @s ~ ~ ~ 1.0 1.0
