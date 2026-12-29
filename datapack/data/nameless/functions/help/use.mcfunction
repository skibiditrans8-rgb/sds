execute if score @s bz.help matches 1 run function nameless:help/show
execute if score @s bz.help matches 2 run function nameless:help/unstuck
execute if score @s bz.help matches 3 run function nameless:help/mild
execute if score @s bz.help matches 4 run function nameless:admin/restart_chapter
execute if score @s bz.help matches 5 run function nameless:admin/modeltest
execute if score @s bz.help matches 6 run function nameless:admin/modeltest_clear
execute if score @s bz.help matches 7 run function nameless:admin/modelgallery
execute if score @s bz.help matches 8 run function nameless:ch12/help_pc
execute if score @s bz.help matches 9 run function nameless:admin/skip
execute if score @s bz.help matches 10 run function nameless:end/again
scoreboard players set @s bz.help 0
scoreboard players enable @s bz.help
