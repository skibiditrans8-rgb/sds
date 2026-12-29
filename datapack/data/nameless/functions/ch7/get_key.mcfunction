scoreboard players set #key bz.var 1
function nameless:fx/js/hollow
execute as @a at @s run playsound nameless:world.gear player @s ~ ~ ~ 0.8 1.3
tellraw @a {"text":"…A small iron key hung in the wardrobe. For the third room.","color":"gray","italic":true}
tellraw @a {"text":"Goal: keep walking down the corridor.","color":"yellow"}
