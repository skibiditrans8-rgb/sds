title @a actionbar {"text":"Look for smoke above a campfire. /trigger bz.help points the way.","color":"yellow"}
scoreboard players set #t bz.state 0
execute unless entity @e[type=marker,tag=bz.camp] run function nameless:ch2/new_camp
