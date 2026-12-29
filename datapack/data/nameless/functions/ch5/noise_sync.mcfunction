scoreboard players add @a bz.walk 0
scoreboard players add @a bz.sprint 0
scoreboard players add @a bz.jump 0
scoreboard players operation #walkPrev bz.var = @a[limit=1] bz.walk
scoreboard players operation #sprintPrev bz.var = @a[limit=1] bz.sprint
scoreboard players operation #jumpPrev bz.var = @a[limit=1] bz.jump
scoreboard players set #noise bz.var 0
