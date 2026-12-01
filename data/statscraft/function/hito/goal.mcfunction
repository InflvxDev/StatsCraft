# Interno: la meta revelada (#hgoal, con el formato de stat.f) -> statscraft:tmp hg.
# Usa el mismo formato que los valores; guarda y devuelve r y #v, que pueden estar en uso.
data modify storage statscraft:tmp hgs set from storage statscraft:tmp r
scoreboard players operation #hgv sc.calc = #v sc.calc
scoreboard players operation #v sc.calc = #hgoal sc.calc
data modify storage statscraft:tmp r set value {}
function statscraft:fmt/run
data modify storage statscraft:tmp hg set from storage statscraft:tmp r.s
data modify storage statscraft:tmp r set from storage statscraft:tmp hgs
data remove storage statscraft:tmp hgs
scoreboard players operation #v sc.calc = #hgv sc.calc
