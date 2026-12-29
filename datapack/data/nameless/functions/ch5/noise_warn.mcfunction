scoreboard players set #warned bz.var 1
execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.breath hostile @s ^ ^1.6 ^-2 1.2 1
tellraw @a {"text":"Something can hear me… Quieter.","color":"gray","italic":true}
