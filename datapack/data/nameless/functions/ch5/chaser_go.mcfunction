execute if score #cd bz.var matches -6..6 run tp @s ^ ^ ^0.32 ~ 0
execute unless score #cd bz.var matches -6..6 run tp @s ^ ^ ^0.42 ~ 0
execute at @s if block ~ ~-0.05 ~ #nameless:passable if block ~ ~-0.5 ~ #nameless:passable run tp @s ~ ~-0.5 ~
execute at @s unless block ~ ~0.1 ~ #nameless:passable if block ~ ~1.1 ~ #nameless:passable run tp @s ~ ~1 ~
