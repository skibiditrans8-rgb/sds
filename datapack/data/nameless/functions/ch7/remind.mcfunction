scoreboard players set #t bz.state 0
execute if score #loop bz.var matches 3 if score #box bz.var matches 0 run title @a actionbar {"text":"The music box is in the first room. /trigger bz.help","color":"yellow"}
execute if score #loop bz.var matches 5 if score #key bz.var matches 0 run title @a actionbar {"text":"Look in the wardrobe in the second room.","color":"yellow"}
execute if score #loop bz.var matches 6 run title @a actionbar {"text":"The third room. The scarf on the table.","color":"yellow"}
