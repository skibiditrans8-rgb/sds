scoreboard players enable @a bz.choice
tellraw @a {"text":"Open the chat (T) and click an answer:","color":"gray"}
tellraw @a ["",{"text":"  » "},{"text":"[“Your name is JOSIAH.”]","color":"aqua","underlined":true,"clickEvent":{"action":"run_command","value":"/trigger bz.choice set 1"},"hoverEvent":{"action":"show_text","contents":"/trigger bz.choice set 1"}}]
tellraw @a ["",{"text":"  » "},{"text":"[Tell him your own name]","color":"aqua","underlined":true,"clickEvent":{"action":"run_command","value":"/trigger bz.choice set 2"},"hoverEvent":{"action":"show_text","contents":"/trigger bz.choice set 2"}}]
