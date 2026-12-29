function nameless:ch5/chase_reset
scoreboard players set #chaseT bz.var 0
function nameless:ch5/checkpoint
function nameless:fx/unfreeze
scoreboard players set #amb bz.var 7
stopsound @a ambient
scoreboard players set #ambT bz.var 0
title @a times 0 30 10
title @a subtitle {"text":"to the elevator, east","color":"white","italic":true}
title @a title {"text":"RUN","color":"red"}
tellraw @a {"text":"It caught you. Again: do not look back, just run!","color":"gray"}
