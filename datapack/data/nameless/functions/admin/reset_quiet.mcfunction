function nameless:core/clear_fx
function nameless:core/return_home
stopsound @a
function nameless:levels/mistwood/unload
function nameless:levels/collapse/unload
function nameless:levels/house/unload
function nameless:levels/archive/unload
function nameless:levels/threshold/unload
function nameless:levels/missing/unload
function nameless:ow/cleanup_all
kill @e[tag=bz.ent]
scoreboard players reset * bz.state
scoreboard players reset * bz.joined
