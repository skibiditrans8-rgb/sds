execute unless entity @a[predicate=nameless:in_overworld] run scoreboard players remove #t bz.state 1
execute if score #t bz.state matches 100 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.knock_stone hostile @s ^9 ^ ^4 2.0 1.0
execute if score #t bz.state matches 100 run scoreboard players set #knockOn bz.var 1
execute if score #t bz.state matches 100 run scoreboard players set #knocks bz.var 0
execute if score #t bz.state matches 220 run tellraw @a {"text":"“Three knocks: I am here.” What if… I answered?","color":"gray","italic":true}
execute if score #t bz.state matches 220 run title @a actionbar {"text":"Answer: crouch 3 times","color":"yellow"}
execute if score #knockOn bz.var matches 1 if score #knocks bz.var matches 3.. run function nameless:ch4/answered
execute if score #t bz.state matches 800.. run function nameless:ch4/missed
