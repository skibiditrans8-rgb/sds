execute store result score #rx bz.var run data get entity @a[limit=1] Pos[0]
execute store result score #rz bz.var run data get entity @a[limit=1] Pos[2]
scoreboard players operation #rx bz.var -= #sx bz.var
scoreboard players operation #rz bz.var -= #sz bz.var
scoreboard players operation #rx bz.var *= #rx bz.var
scoreboard players operation #rz bz.var *= #rz bz.var
scoreboard players operation #rx bz.var += #rz bz.var
execute if score #rx bz.var matches 3600.. run function nameless:ch12/ev_ok
