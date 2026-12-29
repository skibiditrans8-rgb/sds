scoreboard players set #moved bz.var 0
execute if block ^ ^0.4 ^0.6 #nameless:passable if block ^ ^1.4 ^0.6 #nameless:passable run function nameless:rig/gm_crawl
execute if score #moved bz.var matches 0 if block ^ ^1.4 ^0.6 #nameless:passable if block ^ ^2.4 ^0.6 #nameless:passable run function nameless:rig/gup_crawl
execute if score #moved bz.var matches 0 rotated ~45 0 if block ^ ^0.4 ^0.7 #nameless:passable if block ^ ^1.4 ^0.7 #nameless:passable run function nameless:rig/gm_crawl
execute if score #moved bz.var matches 0 rotated ~-45 0 if block ^ ^0.4 ^0.7 #nameless:passable if block ^ ^1.4 ^0.7 #nameless:passable run function nameless:rig/gm_crawl
execute if score #moved bz.var matches 0 rotated ~90 0 if block ^ ^0.4 ^0.7 #nameless:passable if block ^ ^1.4 ^0.7 #nameless:passable run function nameless:rig/gm_crawl
execute if score #moved bz.var matches 0 rotated ~-90 0 if block ^ ^0.4 ^0.7 #nameless:passable if block ^ ^1.4 ^0.7 #nameless:passable run function nameless:rig/gm_crawl
execute at @s if block ~ ~-0.05 ~ #nameless:passable if block ~ ~-0.5 ~ #nameless:passable run tp @s ~ ~-0.5 ~
execute at @s unless block ~ ~0.1 ~ #nameless:passable run tp @s ~ ~0.5 ~
