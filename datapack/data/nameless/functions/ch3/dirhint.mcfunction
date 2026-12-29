scoreboard players set #dir bz.var 0
execute as @a[limit=1] at @s as @e[type=marker,tag=bz.lampM,tag=!bz.lit,sort=nearest,limit=1] run function nameless:ch3/dirhint_do
execute if score #dir bz.var matches 1 run tellraw @a {"text":"A faint whisper pulls you towards the east.","color":"gray"}
execute if score #dir bz.var matches 2 run tellraw @a {"text":"A faint whisper pulls you towards the west.","color":"gray"}
execute if score #dir bz.var matches 3 run tellraw @a {"text":"A faint whisper pulls you towards the south.","color":"gray"}
execute if score #dir bz.var matches 4 run tellraw @a {"text":"A faint whisper pulls you towards the north.","color":"gray"}
execute if score #dir bz.var matches 5 run tellraw @a {"text":"A faint whisper pulls you towards the south-east.","color":"gray"}
execute if score #dir bz.var matches 6 run tellraw @a {"text":"A faint whisper pulls you towards the north-east.","color":"gray"}
execute if score #dir bz.var matches 7 run tellraw @a {"text":"A faint whisper pulls you towards the south-west.","color":"gray"}
execute if score #dir bz.var matches 8 run tellraw @a {"text":"A faint whisper pulls you towards the north-west.","color":"gray"}
