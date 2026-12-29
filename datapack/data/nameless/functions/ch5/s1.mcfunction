execute unless entity @a[predicate=nameless:in_collapse] run function nameless:ch5/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch5/respawn
function nameless:ch5/drips
execute if score #t bz.state matches 30 run title @a times 20 70 30
execute if score #t bz.state matches 30 run title @a subtitle {"text":"Chapter II","color":"dark_gray","italic":true}
execute if score #t bz.state matches 30 run title @a title {"text":"The Collapse","color":"white"}
execute if score #t bz.state matches 150 run tellraw @a {"text":"A mine. The beams creak as if someone were still holding them up.","color":"gray","italic":true}
execute if score #t bz.state matches 240 run tellraw @a {"text":"In the Silent Deep sound attracts it. Do not run or jump. Sneak (Shift) on gravel.","color":"red"}
execute if score #t bz.state matches 300 run tellraw @a {"text":"Goal: find the 3 parts of the elevator winch (side rooms).","color":"yellow"}
execute if score #t bz.state matches 320.. run scoreboard players set #noiseGrace bz.var 20
execute if score #t bz.state matches 320.. run function nameless:ch5/noise_sync
execute if score #t bz.state matches 320.. run function nameless:fx/scares_dim
execute if score #t bz.state matches 320.. run scoreboard players set #step bz.state 2
execute if score #t bz.state matches 320.. run scoreboard players set #t bz.state 0
