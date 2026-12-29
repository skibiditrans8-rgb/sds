function nameless:fx/cap/cleanup
kill @e[type=armor_stand,tag=bz.fig,tag=!bz.keep]
scoreboard players set #cap bz.var 1
scoreboard players set #capT bz.var 0
scoreboard players set #capS bz.var 0
scoreboard players set #capW bz.var 0
scoreboard players set #capSee bz.var 0
scoreboard players set #scares bz.var 0
scoreboard players set #capGone bz.var 0
function nameless:fx/capture_pick
scoreboard players set #mod bz.var 2
function nameless:util/rng
scoreboard players operation #capWind bz.var = #rng bz.var
scoreboard players set #mod bz.var 80
function nameless:util/rng
scoreboard players operation #capR bz.var = #rng bz.var
scoreboard players add #capR bz.var 100
