execute if score #chapter bz.state matches 9 if score #step bz.state matches 5 run scoreboard players set #seq bz.var 0
execute if score #chapter bz.state matches 9 if score #step bz.state matches 5 run scoreboard players set #mel bz.var 1
execute if score #chapter bz.state matches 9 unless score #step bz.state matches 5 run playsound nameless:music.box_fragment record @a 0.5 66 -1.5 1.5 1
