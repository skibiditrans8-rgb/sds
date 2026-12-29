scoreboard players enable @a bz.choice
tellraw @a {"text":"Open the chat (T) and click an answer:","color":"gray"}
tellraw @a ["",{"text":"  » "},{"text":"[“Remember him too.”]","color":"aqua","underlined":true,"clickEvent":{"action":"run_command","value":"/trigger bz.choice set 3"},"hoverEvent":{"action":"show_text","contents":"/trigger bz.choice set 3"}}]
tellraw @a ["",{"text":"  » "},{"text":"[“Let him be forgotten.”]","color":"aqua","underlined":true,"clickEvent":{"action":"run_command","value":"/trigger bz.choice set 4"},"hoverEvent":{"action":"show_text","contents":"/trigger bz.choice set 4"}}]
