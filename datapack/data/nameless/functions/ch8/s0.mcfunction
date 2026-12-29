execute unless entity @a[predicate=nameless:in_overworld] run scoreboard players remove #t bz.state 1
execute if score #t bz.state matches 2 run time set 13500
execute if score #t bz.state matches 2 run weather clear
execute if score #t bz.state matches 2 run scoreboard players set #amb bz.var 6
execute if score #t bz.state matches 140 run tellraw @a {"text":"I remember that house. Even though I have never been inside.","color":"gray","italic":true}
execute if score #t bz.state matches 320 run tellraw @a {"text":"Another note. The handwriting trembles more and more.","color":"gray","italic":true}
execute if score #t bz.state matches 320 run give @a minecraft:written_book{title:'Edmund\'s Journal 4/4',author:"Edmund Crowe",pages:['{"text":"I remember the melody. His mother used to sing it to him. I built him a music box so he could hear it underground."}','{"text":"Now I understand: he does not want to kill. He wants someone to REMEMBER him."}','{"text":"What is erased does not vanish. It ends up in the Archive."}','{"text":"I am going there. If I do not come back and a door stands in front of you, go in. And remember the melody."}']} 1
execute if score #t bz.state matches 320 run execute as @a at @s run playsound nameless:world.page player @s ~ ~ ~ 1.0 1.0
execute if score #t bz.state matches 320 run tellraw @a {"text":"✎ Journal page (4/4)","color":"gold","bold":true}
execute if score #t bz.state matches 320 run tellraw @a {"text":"I remember the melody. His mother used to sing it to him. I built him a music box so he could hear it underground.","color":"yellow","italic":true}
execute if score #t bz.state matches 320 run tellraw @a {"text":"Now I understand: he does not want to kill. He wants someone to REMEMBER him.","color":"yellow","italic":true}
execute if score #t bz.state matches 320 run tellraw @a {"text":"What is erased does not vanish. It ends up in the Archive.","color":"yellow","italic":true}
execute if score #t bz.state matches 320 run tellraw @a {"text":"I am going there. If I do not come back and a door stands in front of you, go in. And remember the melody.","color":"yellow","italic":true}
execute if score #t bz.state matches 700.. run function nameless:fx/scares_on
execute if score #t bz.state matches 700.. run scoreboard players set #scareT bz.var 300
execute if score #t bz.state matches 700.. run scoreboard players set #step bz.state 1
execute if score #t bz.state matches 700.. run scoreboard players set #t bz.state 0
