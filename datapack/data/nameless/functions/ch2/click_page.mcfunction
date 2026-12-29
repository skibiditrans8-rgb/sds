tellraw @a {"text":"✎ Journal page (1/4)","color":"gold","bold":true}
tellraw @a {"text":"If you are reading this, someone is living here again.","color":"yellow","italic":true}
tellraw @a {"text":"My name is Edmund Crowe. I was a cartographer. I write everything down, because I forget.","color":"yellow","italic":true}
tellraw @a {"text":"Every night I hear three knocks. Always three. Do not look for where they come from.","color":"yellow","italic":true}
tellraw @a {"text":"And if you see someone standing there, watching: do not stare back. The longer you see him, the more he IS.","color":"yellow","italic":true}
execute unless score #cPage bz.var matches 1 run function nameless:ch2/first_page
