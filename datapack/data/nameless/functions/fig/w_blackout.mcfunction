playsound nameless:jumpscare.hit hostile @a ~ ~1 ~ 2 0.6
execute as @a[limit=1] at @s run playsound nameless:nameless.breath hostile @s ~ ~ ~ 1.4 0.7
title @a times 0 24 14
title @a subtitle {"text":""}
title @a title {"text":"\uE00C","font":"nameless:scare"}
nameless fx @a hidechat 38
function nameless:fig/w_end
