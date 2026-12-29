execute unless entity @a[predicate=nameless:in_overworld] run scoreboard players remove #t bz.state 1
execute unless entity @e[type=armor_stand,tag=bz.watcher] run scoreboard players remove #wCool bz.var 1
execute if score #wCool bz.var matches ..0 if entity @a[predicate=nameless:in_overworld] run function nameless:ch2/watch
execute if score #t bz.state matches 1500 run tellraw @a ["",{"text":"<???> ","color":"dark_gray","obfuscated":false},{"text":"why don't you remember me","color":"dark_red","italic":true}]
execute if score #t bz.state matches 2800 run function nameless:fx/ghost_text
execute if score #t bz.state matches 4200.. run function nameless:ch6/calm
