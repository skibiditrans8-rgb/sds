execute if score #jsT bz.var matches 1 run execute as @a at @s run playsound nameless:scare.static hostile @s ~ ~ ~ 0.8 1.0
execute if score #jsT bz.var matches 1 run title @a title {"text":"\uE007","font":"nameless:scare"}
execute if score #jsT bz.var matches 3 run title @a title {"text":"\uE008","font":"nameless:scare"}
execute if score #jsT bz.var matches 5 run title @a title {"text":"\uE009","font":"nameless:scare"}
execute if score #jsT bz.var matches 7 run title @a title {"text":"\uE007","font":"nameless:scare"}
execute if score #jsT bz.var matches 9 run title @a title {"text":"\uE008","font":"nameless:scare"}
execute if score #jsT bz.var matches 11 run title @a title {"text":"\uE009","font":"nameless:scare"}
execute if score #jsT bz.var matches 16.. run function nameless:fx/js_end
