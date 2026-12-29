execute unless entity @a[predicate=nameless:in_overworld] run scoreboard players remove #t bz.state 1
execute if score #t bz.state matches 2 run time set 18000
execute if score #t bz.state matches 2 run weather thunder 6000
execute if score #t bz.state matches 2 run scoreboard players set #amb bz.var 6
execute if score #t bz.state matches 140 run tellraw @a {"text":"The mine. The beam. Someone told me to run…","color":"gray","italic":true}
execute if score #t bz.state matches 300 run tellraw @a {"text":"Another note.","color":"gray","italic":true}
execute if score #t bz.state matches 300 run give @a minecraft:written_book{title:'Edmund\'s Journal 3/4',author:"Edmund Crowe",pages:['{"text":"He held up the beam so I could get out. I said: \\"I\'ll come back for you.\\""}','{"text":"I did not come back. I was afraid."}','{"text":"Then I told everyone I had gone down alone."}','{"text":"There are holes in my maps. Scratched-out names, burnt pages. Those are my hands. I am the one who erased him."}']} 1
execute if score #t bz.state matches 300 run execute as @a at @s run playsound nameless:world.page player @s ~ ~ ~ 1.0 1.0
execute if score #t bz.state matches 300 run tellraw @a {"text":"✎ Journal page (3/4)","color":"gold","bold":true}
execute if score #t bz.state matches 300 run tellraw @a {"text":"He held up the beam so I could get out. I said: \"I'll come back for you.\"","color":"yellow","italic":true}
execute if score #t bz.state matches 300 run tellraw @a {"text":"I did not come back. I was afraid.","color":"yellow","italic":true}
execute if score #t bz.state matches 300 run tellraw @a {"text":"Then I told everyone I had gone down alone.","color":"yellow","italic":true}
execute if score #t bz.state matches 300 run tellraw @a {"text":"There are holes in my maps. Scratched-out names, burnt pages. Those are my hands. I am the one who erased him.","color":"yellow","italic":true}
execute if score #t bz.state matches 760.. run function nameless:fx/scares_on
execute if score #t bz.state matches 760.. run scoreboard players set #step bz.state 1
execute if score #t bz.state matches 760.. run scoreboard players set #t bz.state 0
