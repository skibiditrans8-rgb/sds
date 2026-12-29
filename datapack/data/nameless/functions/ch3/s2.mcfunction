execute unless entity @a[predicate=nameless:in_mistwood] run function nameless:ch3/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch3/respawn
function nameless:fx/keep_dark
execute if score #angelDelay bz.var matches 1.. run scoreboard players remove #angelDelay bz.var 1
execute if score #angelDelay bz.var matches 1 run function nameless:ch3/awaken
execute if score #angel bz.var matches 1 unless entity @e[type=armor_stand,tag=bz.angel] run function nameless:ch3/spawn_angel
execute if score #grace bz.var matches 1.. run scoreboard players remove #grace bz.var 1
execute if score #trap bz.var matches 0 at @e[type=marker,tag=bz.trap] if entity @a[distance=..2.8] run function nameless:ch3/trap
execute if score #t bz.state matches 3 run function nameless:fx/scares_dim
function nameless:ch3/lamp_cue
execute if score #lamps bz.var matches 3.. run function nameless:ch3/open_gate
execute if score #t bz.state matches 4200.. run function nameless:ch3/remind
