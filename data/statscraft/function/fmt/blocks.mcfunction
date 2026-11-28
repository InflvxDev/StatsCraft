# bloques -> "123 bloques"
execute store result storage statscraft:tmp f.a int 1 run scoreboard players get #v sc.calc
function statscraft:fmt/s_blocks with storage statscraft:tmp f
