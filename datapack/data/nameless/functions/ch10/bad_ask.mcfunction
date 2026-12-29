scoreboard players enable @a bz.choice
tellraw @a {"text":"BAD ENDING","color":"dark_red","bold":true}
tellraw @a {"text":"He took your name. Do you want to try again?","color":"gray"}
tellraw @a ["",{"text":"  » "},{"text":"[Yes — face him again]","color":"green","underlined":true,"clickEvent":{"action":"run_command","value":"/trigger bz.choice set 5"},"hoverEvent":{"action":"show_text","contents":"/trigger bz.choice set 5"}}]
tellraw @a ["",{"text":"  » "},{"text":"[No — end it here]","color":"red","underlined":true,"clickEvent":{"action":"run_command","value":"/trigger bz.choice set 6"},"hoverEvent":{"action":"show_text","contents":"/trigger bz.choice set 6"}}]
