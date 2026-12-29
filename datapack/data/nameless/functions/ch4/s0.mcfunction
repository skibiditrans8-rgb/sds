execute unless entity @a[predicate=nameless:in_overworld] run scoreboard players remove #t bz.state 1
execute if score #t bz.state matches 2 run time set 14000
execute if score #t bz.state matches 2 run weather clear
execute if score #t bz.state matches 2 run scoreboard players set #amb bz.var 6
execute if score #t bz.state matches 100 run tellraw @a {"text":"I'm back… Why is it night already?","color":"gray","italic":true}
execute if score #t bz.state matches 260 run tellraw @a {"text":"There is a note in my pocket that was not there before.","color":"gray","italic":true}
execute if score #t bz.state matches 260 run give @a minecraft:written_book{title:'Edmund\'s Journal 2/4',author:"Edmund Crowe",pages:['{"text":"You have been in the forest, haven\'t you? He shows what he remembers. He does not know why himself."}','{"text":"Three knocks meant: \\"It\'s me. I am here.\\" That was our agreement."}','{"text":"...Whose agreement?"}','{"text":"I remember someone knocking on my door. And I did not answer."}']} 1
execute if score #t bz.state matches 260 run execute as @a at @s run playsound nameless:world.page player @s ~ ~ ~ 1.0 1.0
execute if score #t bz.state matches 260 run tellraw @a {"text":"✎ Journal page (2/4)","color":"gold","bold":true}
execute if score #t bz.state matches 260 run tellraw @a {"text":"You have been in the forest, haven't you? He shows what he remembers. He does not know why himself.","color":"yellow","italic":true}
execute if score #t bz.state matches 260 run tellraw @a {"text":"Three knocks meant: \"It's me. I am here.\" That was our agreement.","color":"yellow","italic":true}
execute if score #t bz.state matches 260 run tellraw @a {"text":"...Whose agreement?","color":"yellow","italic":true}
execute if score #t bz.state matches 260 run tellraw @a {"text":"I remember someone knocking on my door. And I did not answer.","color":"yellow","italic":true}
execute if score #t bz.state matches 700.. run function nameless:fx/scares_on
execute if score #t bz.state matches 700.. run scoreboard players set #step bz.state 1
execute if score #t bz.state matches 700.. run scoreboard players set #t bz.state 0
