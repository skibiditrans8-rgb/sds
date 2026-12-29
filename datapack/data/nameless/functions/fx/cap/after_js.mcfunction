scoreboard players add #capT bz.var 1
execute unless score #frozen bz.var matches 1 run function nameless:fx/freeze
execute if score #capT bz.var matches 8.. if score #js bz.var matches 0 run function nameless:fx/cap/fade_go
execute if score #capT bz.var matches 400.. run function nameless:fx/cap/fade_go
