# Interno: inserta queue[0] {n, v, d} en "sorted" en su posición (búsqueda binaria) y sigue (recursivo)
data modify storage statscraft:tmp row set from storage statscraft:tmp queue[0]
execute store result score #v sc.calc run data get storage statscraft:tmp row.v
scoreboard players set #lo sc.calc 0
execute store result score #hi sc.calc run data get storage statscraft:tmp sorted
function statscraft:rank/bsearch
execute store result storage statscraft:tmp b.i int 1 run scoreboard players get #lo sc.calc
function statscraft:rank/insert with storage statscraft:tmp b
data remove storage statscraft:tmp queue[0]
execute if data storage statscraft:tmp queue[0] run function statscraft:hito/collect
