function nameless:ow/cleanup_door
execute as @a[limit=1] at @s if predicate nameless:in_overworld run function nameless:ch8/find_door
