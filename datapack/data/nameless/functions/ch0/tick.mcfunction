execute if entity @a[predicate=nameless:in_overworld] run scoreboard players add #t bz.state 1
execute if score #t bz.state matches 2 run gamerule doInsomnia false
execute if score #t bz.state matches 60 run tellraw @a {"text":"══ NAMELESS ══","color":"dark_red","bold":true}
execute if score #t bz.state matches 60 run tellraw @a {"text":"Warning: sudden loud jumpscares and flashing images. Do not play if you have photosensitive epilepsy.","color":"red"}
execute if score #t bz.state matches 60 run tellraw @a {"text":"Best played with headphones (not too loud) and the brightness set to “Moody”. Keep the Ambient and Hostile Creatures sounds on.","color":"gray"}
execute if score #t bz.state matches 60 run tellraw @a {"text":"If you die inside one of the dimensions, you keep your items. Play normally. The story will find you.","color":"gray"}
execute if score #t bz.state matches 60 run tellraw @a ["",{"text":"Stuck? Type ","color":"gray"},{"text":"/trigger bz.help","color":"aqua","underlined":true,"clickEvent":{"action":"run_command","value":"/trigger bz.help"}}]
execute if score #t bz.state matches 300.. run function nameless:ch1/start
