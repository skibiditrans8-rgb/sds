execute if score #bang bz.var matches 3 run function nameless:ch5/chaser_back
execute unless score #bang bz.var matches 3 run nameless step 0.32 0.42
scoreboard players operation #anim bz.var = @s bz.life
scoreboard players operation #anim bz.var %= #c40 bz.var
execute if score #anim bz.var matches 1 if score @s bz.life matches 80.. at @s run playsound nameless:monster.scream_far hostile @a ~ ~1 ~ 2 1.1
execute if score #bang bz.var matches 1 if entity @s[x=29.9,y=63,z=77,dx=4,dy=4,dz=5] run function nameless:ch5/bang_start
execute if score #bang bz.var matches 3 if entity @s[x=0,y=60,z=70,dx=14.9,dy=10,dz=12] run function nameless:ch5/bang_gone
execute unless score #bang bz.var matches 1.. at @s if entity @a[distance=..1.5] run function nameless:ch5/chase_caught
