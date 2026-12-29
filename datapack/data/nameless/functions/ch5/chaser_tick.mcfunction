scoreboard players add @s bz.life 1
execute if score #bang bz.var matches 2 run function nameless:ch5/bang_tick
execute unless score #bang bz.var matches 2 run function nameless:ch5/chaser_follow
