function nameless:levels/prep_tick
function nameless:core/dispatch
execute if score #cap bz.var matches 1..8 run function nameless:fx/capture_tick
execute if score #js bz.var matches 1.. run function nameless:fx/js_tick
function nameless:fx/amb_tick
function nameless:rig/tick_all
function nameless:fx/freeze_tick
scoreboard players remove @e[type=interaction,scores={bz.cd=1..}] bz.cd 1
execute as @e[type=interaction,tag=bz.click] if data entity @s interaction at @s run function nameless:core/clicked
execute as @e[type=interaction,tag=bz.click] if data entity @s attack at @s run function nameless:core/clicked
execute if score #scares bz.var matches 1.. run function nameless:fx/scare_tick
function nameless:fx/bed_tick
execute as @e[type=text_display,tag=bz.ghosttext] run function nameless:fx/ghost_text_tick
execute if score #knockOn bz.var matches 1 run function nameless:core/knock_tick
function nameless:core/choices
execute if score #peek bz.var matches 1.. run function nameless:haunt/peek_tick
function nameless:fx/eyes_tick
execute if score #windBack bz.var matches 1.. run function nameless:fx/wind_tick
execute if score #circT bz.var matches 1.. run function nameless:fx/circ_tick
execute unless score #js bz.var matches 1.. unless score #cap bz.var matches 1..4 if entity @a[predicate=nameless:in_overworld] run function nameless:fx/atmo_gate
execute if score #sWhich bz.var matches 1.. run function nameless:ow/far_step
scoreboard players add #trT bz.var 1
execute if score #trT bz.var matches 20.. if score #chapter bz.state matches ..8 run function nameless:ow/trail_tick
execute if score #trT bz.var matches 20.. run scoreboard players set #trT bz.var 0
execute as @a unless score @s bz.bu matches 1 run scoreboard players set @s bz.bt 0
scoreboard players set @a bz.bu 0
execute if score #chapter bz.state matches 0..9 run function nameless:m1/watch_clock
execute as @e[type=armor_stand,tag=bz.dop] at @s run function nameless:ch12/dop_tick
execute if score #rjP bz.var matches 1.. run function nameless:end/wait
execute if score #afterJs bz.var matches 1.. if score #js bz.var matches 0 run function nameless:fx/after_run
