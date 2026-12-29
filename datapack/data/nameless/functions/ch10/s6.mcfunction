execute unless entity @a[predicate=nameless:in_threshold] run function nameless:ch10/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch10/respawn
execute if score #t bz.state matches 2 run scoreboard players set #amb bz.var 0
execute if score #t bz.state matches 2 run scoreboard players set #bDp bz.var 0
execute if score #t bz.state matches 2 run function nameless:ch10/lamp_on
execute if score #t bz.state matches 2 run tellraw @a {"text":"He kneels. The light has not gone out.","color":"gray","italic":true}
execute if score #t bz.state matches 2 run execute as @a at @s run playsound nameless:world.memory player @s ~ ~ ~ 1.0 0.7
execute if score #t bz.state matches 36 run scoreboard players set #bDp bz.var 1
execute if score #t bz.state matches 36 run effect give @a minecraft:darkness 4 0 true
execute if score #t bz.state matches 36 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:boss.roar hostile @a ~ ~ ~ 3.5 0.5
execute if score #t bz.state matches 36 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:entity.warden.sonic_boom hostile @a ~ ~ ~ 3 0.5
execute if score #t bz.state matches 36 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:jumpscare.shriek hostile @a ~ ~ ~ 0.8 0.55
execute if score #t bz.state matches 36 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:flash ~ ~2 ~ 0 0 0 0 1 force
execute if score #t bz.state matches 40 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave1
execute if score #t bz.state matches 42 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave2
execute if score #t bz.state matches 44 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave3
execute if score #t bz.state matches 46 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave4
execute if score #t bz.state matches 48 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave5
execute if score #t bz.state matches 50 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave6
execute if score #t bz.state matches 52 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave7
execute if score #t bz.state matches 54 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave8
execute if score #t bz.state matches 56 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave9
execute if score #t bz.state matches 58 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave10
execute if score #t bz.state matches 54 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave1
execute if score #t bz.state matches 56 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave2
execute if score #t bz.state matches 58 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave3
execute if score #t bz.state matches 60 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave4
execute if score #t bz.state matches 62 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave5
execute if score #t bz.state matches 64 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave6
execute if score #t bz.state matches 66 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave7
execute if score #t bz.state matches 68 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave8
execute if score #t bz.state matches 70 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave9
execute if score #t bz.state matches 72 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave10
execute if score #t bz.state matches 68 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave1
execute if score #t bz.state matches 70 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave2
execute if score #t bz.state matches 72 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave3
execute if score #t bz.state matches 74 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave4
execute if score #t bz.state matches 76 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave5
execute if score #t bz.state matches 78 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave6
execute if score #t bz.state matches 80 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave7
execute if score #t bz.state matches 82 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave8
execute if score #t bz.state matches 84 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave9
execute if score #t bz.state matches 86 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave10
execute if score #t bz.state matches 82 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave1
execute if score #t bz.state matches 84 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave2
execute if score #t bz.state matches 86 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave3
execute if score #t bz.state matches 88 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave4
execute if score #t bz.state matches 90 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave5
execute if score #t bz.state matches 92 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave6
execute if score #t bz.state matches 94 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave7
execute if score #t bz.state matches 96 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave8
execute if score #t bz.state matches 98 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave9
execute if score #t bz.state matches 100 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave10
execute if score #t bz.state matches 96 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave1
execute if score #t bz.state matches 98 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave2
execute if score #t bz.state matches 100 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave3
execute if score #t bz.state matches 102 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave4
execute if score #t bz.state matches 104 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave5
execute if score #t bz.state matches 106 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave6
execute if score #t bz.state matches 108 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave7
execute if score #t bz.state matches 110 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave8
execute if score #t bz.state matches 112 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave9
execute if score #t bz.state matches 114 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:boss/dwave10
execute if score #t bz.state matches 36 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 37 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 38 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 39 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 40 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 41 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 42 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 43 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 44 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 45 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 46 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 47 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 48 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 49 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 50 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 51 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 52 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 53 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 54 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 55 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 56 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 57 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 58 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 59 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 60 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 61 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 62 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 63 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 64 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 65 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 66 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 67 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 68 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 69 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 70 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 71 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 72 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 73 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 74 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 75 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 76 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 77 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 78 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 79 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 80 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 81 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 82 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 83 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 84 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 85 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 86 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 87 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 88 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 89 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 90 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 91 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 92 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 93 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 94 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 95 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 96 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 97 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 98 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 99 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 100 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 101 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 102 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 103 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 104 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 105 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 106 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 107 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 108 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 109 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 110 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 111 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 112 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 113 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 114 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 115 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 116 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 117 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 118 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 119 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 120 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 121 run execute as @a at @s run tp @s ~ ~ ~ ~-0.77 ~-0.35
execute if score #t bz.state matches 122 run execute as @a at @s run tp @s ~ ~ ~ ~0.56 ~-0.49
execute if score #t bz.state matches 123 run execute as @a at @s run tp @s ~ ~ ~ ~-0.63 ~0.42
execute if score #t bz.state matches 124 run execute as @a at @s run tp @s ~ ~ ~ ~0.70 ~0.42
execute if score #t bz.state matches 60 run effect give @a minecraft:darkness 3 0 true
execute if score #t bz.state matches 60 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:boss.roar hostile @a ~ ~ ~ 3.0 0.5
execute if score #t bz.state matches 60 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:jumpscare.shriek hostile @a ~ ~ ~ 0.7 0.55
execute if score #t bz.state matches 60 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:sonic_boom ~ ~2.2 ~ 0 0 0 0 1 force
execute if score #t bz.state matches 84 run effect give @a minecraft:darkness 3 0 true
execute if score #t bz.state matches 84 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:boss.roar hostile @a ~ ~ ~ 3.0 0.6
execute if score #t bz.state matches 84 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:jumpscare.shriek hostile @a ~ ~ ~ 0.7 0.55
execute if score #t bz.state matches 84 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:sonic_boom ~ ~2.2 ~ 0 0 0 0 1 force
execute if score #t bz.state matches 108 run effect give @a minecraft:darkness 3 0 true
execute if score #t bz.state matches 108 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:boss.roar hostile @a ~ ~ ~ 3.0 0.7
execute if score #t bz.state matches 108 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:jumpscare.shriek hostile @a ~ ~ ~ 0.7 0.55
execute if score #t bz.state matches 108 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:sonic_boom ~ ~2.2 ~ 0 0 0 0 1 force
execute if score #t bz.state matches 46 run scoreboard players set #bDp bz.var 0
execute if score #t bz.state matches 48 run scoreboard players set #bDp bz.var 1
execute if score #t bz.state matches 58 run scoreboard players set #bDp bz.var 0
execute if score #t bz.state matches 60 run scoreboard players set #bDp bz.var 1
execute if score #t bz.state matches 70 run scoreboard players set #bDp bz.var 0
execute if score #t bz.state matches 72 run scoreboard players set #bDp bz.var 1
execute if score #t bz.state matches 82 run scoreboard players set #bDp bz.var 0
execute if score #t bz.state matches 84 run scoreboard players set #bDp bz.var 1
execute if score #t bz.state matches 94 run scoreboard players set #bDp bz.var 0
execute if score #t bz.state matches 96 run scoreboard players set #bDp bz.var 1
execute if score #t bz.state matches 106 run scoreboard players set #bDp bz.var 0
execute if score #t bz.state matches 108 run scoreboard players set #bDp bz.var 1
execute if score #t bz.state matches 124 run scoreboard players set #bDp bz.var 0
execute if score #t bz.state matches 124 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:nameless.moan hostile @a ~ ~ ~ 1.6 0.6
execute if score #t bz.state matches 124 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:soul ~ ~1 ~ 0.4 0.8 0.4 0.03 40 force
execute if score #t bz.state matches 150 run tellraw @a ["",{"text":"<???> ","color":"dark_gray","obfuscated":false},{"text":"…who… am I…?","color":"dark_red","italic":true}]
execute if score #t bz.state matches 230.. run function nameless:ch10/ask_name
execute if score #t bz.state matches 230.. run scoreboard players set #step bz.state 7
execute if score #t bz.state matches 230.. run scoreboard players set #t bz.state 0
