execute unless entity @a[predicate=nameless:in_threshold] run function nameless:ch10/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch10/respawn
execute if score #t bz.state matches 5 run execute in nameless:threshold run playsound nameless:nameless.knock_stone hostile @a 0.5 65 11 3 0.85
execute if score #t bz.state matches 40 run tellraw @a ["",{"text":"<???> ","color":"dark_gray","obfuscated":false},{"text":"…someone… knocked.","color":"dark_red","italic":true}]
execute if score #t bz.state matches 90 run scoreboard players set #bSt bz.var 8
execute if score #t bz.state matches 90 run function nameless:boss/spawn
execute if score #t bz.state matches 90 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 10
execute if score #t bz.state matches 90 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 8
execute if score #t bz.state matches 90 run effect give @a minecraft:darkness 6 0 true
execute if score #t bz.state matches 90 run execute as @a at @s run playsound nameless:nameless.vanish hostile @s ~ ~ ~ 1.0 0.7
execute if score #t bz.state matches 90 run execute in nameless:threshold run particle minecraft:soul 0.5 64.4 8.5 1.4 0.2 1.4 0.04 90 force
execute if score #t bz.state matches 90 run execute in nameless:threshold run particle minecraft:large_smoke 0.5 64.1 8.5 1.8 0.1 1.8 0.02 50 force
execute if score #t bz.state matches 108 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:boss.stun hostile @a ~ ~ ~ 2.0 0.6
execute if score #t bz.state matches 108 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:explosion ~ ~0.3 ~ 1.2 0.1 1.2 0 6 force
execute if score #t bz.state matches 110 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 17
execute if score #t bz.state matches 110 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 14
execute if score #t bz.state matches 116 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 20
execute if score #t bz.state matches 116 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 24
execute if score #t bz.state matches 121 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 0
execute if score #t bz.state matches 121 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 0
execute if score #t bz.state matches 128 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 13
execute if score #t bz.state matches 128 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 11
execute if score #t bz.state matches 128 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:entity.warden.sonic_charge hostile @a ~ ~ ~ 3 0.8
execute if score #t bz.state matches 128 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:nameless.breath hostile @a ~ ~ ~ 2.5 0.55
execute if score #t bz.state matches 128 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 129 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 130 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 131 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 132 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 133 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 134 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 135 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 136 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 137 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 138 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 139 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 140 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 141 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 142 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 143 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 144 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 145 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 146 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 147 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 148 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 149 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run execute positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #t bz.state matches 151 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave1
execute if score #t bz.state matches 152 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave2
execute if score #t bz.state matches 153 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave3
execute if score #t bz.state matches 154 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave4
execute if score #t bz.state matches 155 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave5
execute if score #t bz.state matches 156 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave6
execute if score #t bz.state matches 157 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave7
execute if score #t bz.state matches 158 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave8
execute if score #t bz.state matches 159 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave9
execute if score #t bz.state matches 160 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave10
execute if score #t bz.state matches 161 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave11
execute if score #t bz.state matches 162 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave12
execute if score #t bz.state matches 163 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave13
execute if score #t bz.state matches 164 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave14
execute if score #t bz.state matches 165 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave15
execute if score #t bz.state matches 166 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave16
execute if score #t bz.state matches 167 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave17
execute if score #t bz.state matches 168 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/scr_wave18
execute if score #t bz.state matches 151 run execute as @a at @s run tp @s ~ ~ ~ ~0.80 ~0.48
execute if score #t bz.state matches 152 run execute as @a at @s run tp @s ~ ~ ~ ~-0.88 ~-0.40
execute if score #t bz.state matches 153 run execute as @a at @s run tp @s ~ ~ ~ ~0.64 ~-0.56
execute if score #t bz.state matches 154 run execute as @a at @s run tp @s ~ ~ ~ ~-0.72 ~0.48
execute if score #t bz.state matches 155 run execute as @a at @s run tp @s ~ ~ ~ ~0.80 ~0.48
execute if score #t bz.state matches 156 run execute as @a at @s run tp @s ~ ~ ~ ~-0.88 ~-0.40
execute if score #t bz.state matches 157 run execute as @a at @s run tp @s ~ ~ ~ ~0.64 ~-0.56
execute if score #t bz.state matches 158 run execute as @a at @s run tp @s ~ ~ ~ ~-0.72 ~0.48
execute if score #t bz.state matches 159 run execute as @a at @s run tp @s ~ ~ ~ ~0.80 ~0.48
execute if score #t bz.state matches 160 run execute as @a at @s run tp @s ~ ~ ~ ~-0.88 ~-0.40
execute if score #t bz.state matches 161 run execute as @a at @s run tp @s ~ ~ ~ ~0.64 ~-0.56
execute if score #t bz.state matches 162 run execute as @a at @s run tp @s ~ ~ ~ ~-0.72 ~0.48
execute if score #t bz.state matches 163 run execute as @a at @s run tp @s ~ ~ ~ ~0.80 ~0.48
execute if score #t bz.state matches 164 run execute as @a at @s run tp @s ~ ~ ~ ~-0.88 ~-0.40
execute if score #t bz.state matches 165 run execute as @a at @s run tp @s ~ ~ ~ ~0.64 ~-0.56
execute if score #t bz.state matches 166 run execute as @a at @s run tp @s ~ ~ ~ ~-0.72 ~0.48
execute if score #t bz.state matches 167 run execute as @a at @s run tp @s ~ ~ ~ ~0.80 ~0.48
execute if score #t bz.state matches 168 run execute as @a at @s run tp @s ~ ~ ~ ~-0.88 ~-0.40
execute if score #t bz.state matches 169 run execute as @a at @s run tp @s ~ ~ ~ ~0.64 ~-0.56
execute if score #t bz.state matches 170 run execute as @a at @s run tp @s ~ ~ ~ ~-0.72 ~0.48
execute if score #t bz.state matches 150 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 14
execute if score #t bz.state matches 150 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 12
execute if score #t bz.state matches 150 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:boss.roar hostile @a ~ ~ ~ 3.5 0.55
execute if score #t bz.state matches 150 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:entity.warden.sonic_boom hostile @a ~ ~ ~ 4 0.6
execute if score #t bz.state matches 150 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:jumpscare.shriek hostile @a ~ ~ ~ 0.8 0.6
execute if score #t bz.state matches 150 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:flash ~ ~2.3 ~ 0 0 0 0 1 force
execute if score #t bz.state matches 169 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 20
execute if score #t bz.state matches 169 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 24
execute if score #t bz.state matches 176 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 17
execute if score #t bz.state matches 176 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 14
execute if score #t bz.state matches 176 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:nameless.breath hostile @a ~ ~ ~ 2.0 0.55
execute if score #t bz.state matches 188 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 10
execute if score #t bz.state matches 188 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 8
execute if score #t bz.state matches 188 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:boss.stun hostile @a ~ ~ ~ 1.4 0.6
execute if score #t bz.state matches 214 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:nameless.breath hostile @a ~ ~ ~ 1.8 0.55
execute if score #t bz.state matches 250 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:nameless.breath hostile @a ~ ~ ~ 1.8 0.55
execute if score #t bz.state matches 268 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:nameless.breath hostile @a ~ ~ ~ 1.8 0.55
execute if score #t bz.state matches 304 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:nameless.breath hostile @a ~ ~ ~ 1.8 0.55
execute if score #t bz.state matches 322 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:nameless.breath hostile @a ~ ~ ~ 1.8 0.55
execute if score #t bz.state matches 196 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“He does not remember who he was. He knows only the dark!”","color":"aqua"}]
execute if score #t bz.state matches 286 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“The braziers — light them! The light will show him his own face!”","color":"aqua"}]
execute if score #t bz.state matches 332 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 17
execute if score #t bz.state matches 332 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 14
execute if score #t bz.state matches 332 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:nameless.growl hostile @a ~ ~ ~ 2.0 0.6
execute if score #t bz.state matches 338 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 20
execute if score #t bz.state matches 338 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 24
execute if score #t bz.state matches 344 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 0
execute if score #t bz.state matches 344 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 0
execute if score #t bz.state matches 352 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 12
execute if score #t bz.state matches 352 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 3
execute if score #t bz.state matches 352 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:boss.roar hostile @a ~ ~ ~ 3.0 0.9
execute if score #t bz.state matches 356 run tellraw @a ["",{"text":"Goal: light a brazier (right-click) to stun him for a moment — then jump and strike him on the way down - only critical hits hurt. ","color":"yellow"},{"text":"Stay away from his arms, and step out of the red line when he screams.","color":"gray"}]
execute if score #t bz.state matches 366.. run function nameless:boss/start
execute if score #t bz.state matches 366.. run scoreboard players set #step bz.state 5
execute if score #t bz.state matches 366.. run scoreboard players set #t bz.state 0
