tellraw @a {"text":"Taking you back to the checkpoint...","color":"gray"}
execute if score #chapter bz.state matches 3 if score #indim bz.var matches 1 run function nameless:ch3/respawn
execute if score #chapter bz.state matches 5 if score #indim bz.var matches 1 run function nameless:ch5/respawn
execute if score #chapter bz.state matches 7 if score #indim bz.var matches 1 run function nameless:ch7/respawn
execute if score #chapter bz.state matches 9 if score #indim bz.var matches 1 run function nameless:ch9/respawn
execute if score #chapter bz.state matches 10 if score #indim bz.var matches 1 run function nameless:ch10/respawn
execute if score #chapter bz.state matches 13 if score #indim bz.var matches 1 run function nameless:ch13/respawn
execute unless score #indim bz.var matches 1 run function nameless:help/unstuck_ow
