scoreboard players add @s bz.anim 1
scoreboard players operation #want bz.var = @s bz.shown
execute if entity @s[tag=!bz.sk_b,tag=!bz.sk_j,tag=!bz.sk_e,tag=!bz.sk_m,tag=!bz.sk_p,tag=!bz.sk_k] run function nameless:rig/body_n
execute if entity @s[tag=bz.sk_b] run function nameless:rig/body_b
execute if entity @s[tag=bz.sk_j] run function nameless:rig/body_j
execute if entity @s[tag=bz.sk_e] run function nameless:rig/body_e
execute if entity @s[tag=bz.sk_m] run function nameless:rig/body_m
execute if entity @s[tag=bz.sk_p] run function nameless:rig/body_p
execute if entity @s[tag=bz.sk_k] run function nameless:rig/body_k
execute unless score @s bz.shown = #want bz.var run function nameless:rig/apply
scoreboard players operation #hm bz.var = @s bz.hm
scoreboard players operation #hwant bz.var = #want bz.var
execute if entity @s[tag=!bz.sk_b,tag=!bz.sk_j,tag=!bz.sk_e,tag=!bz.sk_m,tag=!bz.sk_p,tag=!bz.sk_k] run function nameless:rig/head_n
execute if entity @s[tag=bz.sk_b] run function nameless:rig/head_b
execute if entity @s[tag=bz.sk_j] run function nameless:rig/head_j
execute if entity @s[tag=bz.sk_e] run function nameless:rig/head_e
execute if entity @s[tag=bz.sk_m] run function nameless:rig/head_m
execute if entity @s[tag=bz.sk_p] run function nameless:rig/head_p
execute if entity @s[tag=bz.sk_k] run function nameless:rig/head_k
scoreboard players operation #rid bz.var = @s bz.rig
execute as @e[type=armor_stand,tag=bz.rh] if score @s bz.rig = #rid bz.var run function nameless:rig/head_sync
