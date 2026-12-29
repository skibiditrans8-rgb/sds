scoreboard players add #circT bz.var 1
execute if score #circT bz.var matches 6 as @a[limit=1] at @s rotated ~0 0 run function nameless:fx/foot1
execute if score #circT bz.var matches 11 as @a[limit=1] at @s rotated ~45 0 run function nameless:fx/foot1
execute if score #circT bz.var matches 16 as @a[limit=1] at @s rotated ~90 0 run function nameless:fx/foot1
execute if score #circT bz.var matches 21 as @a[limit=1] at @s rotated ~135 0 run function nameless:fx/foot1
execute if score #circT bz.var matches 26 as @a[limit=1] at @s rotated ~180 0 run function nameless:fx/foot1
execute if score #circT bz.var matches 31 as @a[limit=1] at @s rotated ~225 0 run function nameless:fx/foot1
execute if score #circT bz.var matches 36 as @a[limit=1] at @s rotated ~270 0 run function nameless:fx/foot1
execute if score #circT bz.var matches 41 as @a[limit=1] at @s rotated ~315 0 run function nameless:fx/foot1
execute if score #circT bz.var matches 50.. run scoreboard players set #circT bz.var 0
