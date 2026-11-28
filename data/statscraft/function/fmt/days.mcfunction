# ticks -> días del juego (24000 ticks): "12 días"
scoreboard players operation #a sc.calc = #v sc.calc
scoreboard players operation #a sc.calc /= #24000 sc.calc
execute store result storage statscraft:tmp f.a int 1 run scoreboard players get #a sc.calc
function statscraft:fmt/s_days with storage statscraft:tmp f
