function nameless:ow/far_abort
function nameless:ow/cleanup_camp
function nameless:ow/cleanup_door
execute at @e[type=marker,tag=bz.return] run forceload remove ~ ~
kill @e[type=marker,tag=bz.return]
