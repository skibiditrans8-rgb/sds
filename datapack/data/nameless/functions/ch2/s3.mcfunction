execute if score #t bz.state matches 120 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.knock_wood hostile @s ^ ^1 ^-1.5 1.5 0.9
execute if score #t bz.state matches 200 run tellraw @a {"text":"Three knocks. Right behind me. Just like in the journal…","color":"gray","italic":true}
execute if score #t bz.state matches 200 run scoreboard players set #amb bz.var 6
execute if score #t bz.state matches 300.. run scoreboard players set #step bz.state 4
execute if score #t bz.state matches 300.. run scoreboard players set #t bz.state 0
