scoreboard players add #deskT bz.var 1
execute if score #deskT bz.var >= #deskNext bz.var unless score #ev bz.var matches 1.. run function nameless:ch12/desk
scoreboard players add #s12 bz.var 1
execute if score #s12 bz.var matches 20.. run function nameless:ch12/second
execute unless score #ev bz.var matches 1.. run function nameless:ch12/hunt
function nameless:ch12/events
execute if entity @e[type=marker,tag=bz.roomh] run function nameless:ch12/room_wait
scoreboard players add #scT bz.var 1
execute if score #scT bz.var >= #scNext bz.var unless score #ev bz.var matches 1.. run function nameless:ch12/scare
execute unless score #ev bz.var matches 1.. unless entity @e[type=armor_stand,tag=bz.m1hunt] run function nameless:m1/watch_clock
execute if score #tleft bz.var matches 54000 run tellraw @a {"text":"Fifteen minutes gone. Something is waking up.","color":"gray","italic":true}
execute if score #tleft bz.var matches 54000 as @a at @s run playsound minecraft:block.bell.resonate master @s ~ ~ ~ 1 0.6
execute if score #tleft bz.var matches 54000 run nameless fx @a glitch 16
execute if score #tleft bz.var matches 54000 run function nameless:ch12/surge
execute if score #tleft bz.var matches 36000 run tellraw @a {"text":"Half of the time is gone. He is getting faster.","color":"gray","italic":true}
execute if score #tleft bz.var matches 36000 as @a at @s run playsound minecraft:block.bell.resonate master @s ~ ~ ~ 1 0.6
execute if score #tleft bz.var matches 36000 run nameless fx @a glitch 20
execute if score #tleft bz.var matches 36000 run function nameless:ch12/surge
execute if score #tleft bz.var matches 24000 run tellraw @a {"text":"One day left. Twenty minutes.","color":"gray","italic":true}
execute if score #tleft bz.var matches 24000 as @a at @s run playsound minecraft:block.bell.resonate master @s ~ ~ ~ 1 0.6
execute if score #tleft bz.var matches 24000 run nameless fx @a glitch 20
execute if score #tleft bz.var matches 24000 run function nameless:ch12/surge
execute if score #tleft bz.var matches 12000 run tellraw @a {"text":"Ten minutes left.","color":"gray","italic":true}
execute if score #tleft bz.var matches 12000 as @a at @s run playsound minecraft:block.bell.resonate master @s ~ ~ ~ 1 0.6
execute if score #tleft bz.var matches 12000 run nameless fx @a glitch 20
execute if score #tleft bz.var matches 12000 run function nameless:ch12/surge
execute if score #tleft bz.var matches 6000 run tellraw @a {"text":"Five minutes. The world is starting to tear.","color":"gray","italic":true}
execute if score #tleft bz.var matches 6000 as @a at @s run playsound minecraft:block.bell.resonate master @s ~ ~ ~ 1 0.6
execute if score #tleft bz.var matches 6000 run nameless fx @a glitch 30
execute if score #tleft bz.var matches 6000 run function nameless:ch12/surge
execute if score #tleft bz.var matches 1200 run tellraw @a {"text":"ONE MINUTE.","color":"gray","italic":true}
execute if score #tleft bz.var matches 1200 as @a at @s run playsound minecraft:block.bell.resonate master @s ~ ~ ~ 1 0.6
execute if score #tleft bz.var matches 1200 run nameless fx @a glitch 40
execute if score #tleft bz.var matches 1200 run function nameless:ch12/surge
execute if score #tleft bz.var matches ..1200 if score #s12 bz.var matches 10 as @a at @s run playsound minecraft:entity.warden.heartbeat hostile @s ~ ~ ~ 1 1
execute if score #tleft bz.var matches 200 run nameless fx @a glitch 60
scoreboard players add #wldT bz.var 1
execute if score #wldT bz.var >= #wldNext bz.var unless score #ev bz.var matches 1.. run function nameless:ch12/amb
