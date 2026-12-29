execute unless entity @a[predicate=nameless:in_archive] run function nameless:ch9/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..40 run function nameless:ch9/respawn
function nameless:fx/keep_dark
execute unless entity @e[type=armor_stand,tag=bz.edmund_lv,tag=bz.rb] run function nameless:ch9/spawn_edmund
execute if score #t bz.state matches 30 run title @a times 20 70 30
execute if score #t bz.state matches 30 run title @a subtitle {"text":"Chapter IV","color":"dark_gray","italic":true}
execute if score #t bz.state matches 30 run title @a title {"text":"The Archive of Oblivion","color":"white"}
execute if score #t bz.state matches 170 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“Someone has come in… Nobody has come here in a very long time.”","color":"aqua"}]
execute if score #t bz.state matches 270 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“I am what is left of Edmund Crowe. Mostly I remember the guilt.”","color":"aqua"}]
execute if score #t bz.state matches 380 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“My pages are scattered through the Archive. Six of them. Without them I cannot tell you the rest.”","color":"aqua"}]
execute if score #t bz.state matches 490 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“It is a vast place and it keeps its secrets. When you are lost, ask the drawers of the catalogue.”","color":"aqua"}]
execute if score #t bz.state matches 600 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“When the light begins to die, stand beside a lantern. The dark brings something with it. The more of me you find, the more often it comes.”","color":"aqua"}]
execute if score #t bz.state matches 720 run tellraw @a {"text":"Goal: find Edmund's 6 torn pages. Right-click the barrels in the catalogue for hints. Listen for rustling paper.","color":"yellow"}
execute if score #t bz.state matches 740.. run function nameless:fx/scares_dim
execute if score #t bz.state matches 740.. run scoreboard players set #step bz.state 2
execute if score #t bz.state matches 740.. run scoreboard players set #t bz.state 0
