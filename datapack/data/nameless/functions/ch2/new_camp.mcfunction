function nameless:ow/cleanup_camp
execute as @a[limit=1] at @s if predicate nameless:in_overworld run function nameless:ch2/find_camp
