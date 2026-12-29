scoreboard players set #cnt bz.var 0
scoreboard players operation #cnt bz.var += #got1 bz.var
scoreboard players operation #cnt bz.var += #got2 bz.var
scoreboard players operation #cnt bz.var += #got3 bz.var
execute if score #cnt bz.var matches 1 run tellraw @a ["",{"text":"<eli> ","color":"dark_gray"},{"text":"one. i remember my mother's voice again.","color":"light_purple"}]
execute if score #cnt bz.var matches 2 run tellraw @a ["",{"text":"<eli> ","color":"dark_gray"},{"text":"two. it knows you have them. it is walking now.","color":"light_purple"}]
execute if score #cnt bz.var matches 3 run tellraw @a ["",{"text":"<eli> ","color":"dark_gray"},{"text":"three. open LANTERN. please. before it finds the words.","color":"light_purple"}]
execute if score #cnt bz.var matches 3 run tellraw @a {"text":"You have all three discs. Put the computer down, open LANTERN and type admin:discOpen.","color":"light_purple"}
scoreboard players set #huntT bz.var 0
scoreboard players set #huntNext bz.var 2400
scoreboard players set #ev bz.var 0
