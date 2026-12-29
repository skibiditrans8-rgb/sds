execute if score @s bz.anim matches 6.. run scoreboard players set @s bz.anim 0
execute if score @s bz.anim matches 0..2 run scoreboard players set #want bz.var 48
execute if score @s bz.anim matches 3..5 run scoreboard players set #want bz.var 49
execute if score @s bz.anim matches 0 run playsound nameless:monster.crawl hostile @a ~ ~ ~ 1.6 1
