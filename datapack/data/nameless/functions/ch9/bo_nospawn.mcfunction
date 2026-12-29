function nameless:ch9/safe_calc
execute if score #psafe bz.var matches 1 run function nameless:fig/force_rush
execute if score #psafe bz.var matches 1 run tellraw @a {"text":"Something ran past in the dark. The light held it back.","color":"gray","italic":true}
execute if score #psafe bz.var matches 0 run function nameless:ch9/hit_now
function nameless:ch9/bo_end
