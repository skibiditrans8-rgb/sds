execute as @a at @s run playsound nameless:world.page player @s ~ ~ ~ 0.7 0.85
tellraw @a {"text":"✎ A heavy book","color":"gold"}
tellraw @a {"text":"Page after page of one word, in one hand: “Sorry. Sorry. Sorry.” The last one is still wet.","color":"gray","italic":true}
execute if score #aTrap bz.var matches 0 run function nameless:ch9/trap7
