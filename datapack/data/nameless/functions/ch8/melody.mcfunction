scoreboard players set #t bz.state 40
execute at @e[type=marker,tag=bz.door] run playsound nameless:music.box_fragment record @a ~ ~1 ~ 3 1
execute as @a[limit=1] at @s if entity @e[type=marker,tag=bz.door,distance=44..] facing entity @e[type=marker,tag=bz.door,limit=1] feet run playsound nameless:music.box_fragment record @s ^ ^ ^8 1.6 1
