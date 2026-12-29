execute at @e[type=marker,tag=bz.camp] if entity @a[distance=..11] run function nameless:ch2/arrive
execute if score #t bz.state matches 1200.. run function nameless:ch2/remind
