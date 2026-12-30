# Interno: procesa sorted[0] y sigue (recursivo)
scoreboard players add #pos sc.calc 1
data modify storage statscraft:tmp r set value {}
data modify storage statscraft:tmp r.n set from storage statscraft:tmp sorted[0].n
# Solo en los hitos: llegó a la meta
data modify storage statscraft:tmp r.d set from storage statscraft:tmp sorted[0].d
data modify storage statscraft:tmp r.id set from storage statscraft:tmp sorted[0].id
execute store result score #v sc.calc run data get storage statscraft:tmp sorted[0].v
# Puesto compartido en empates (1, 1, 1, 4...): solo cambia cuando cambia el valor
execute unless score #v sc.calc = #prev sc.calc run scoreboard players operation #rank sc.calc = #pos sc.calc
scoreboard players operation #prev sc.calc = #v sc.calc
# ¿Es quien está mirando? (#diff = 0 si los nombres son iguales)
data modify storage statscraft:tmp cmp set from storage statscraft:tmp r.n
execute store success score #diff sc.calc run data modify storage statscraft:tmp cmp set from storage statscraft:tmp me
execute if score #diff sc.calc matches 0 run scoreboard players operation #mypos sc.calc = #rank sc.calc
execute if score #pos sc.calc matches ..100 run function statscraft:rank/row
data remove storage statscraft:tmp sorted[0]
execute if data storage statscraft:tmp sorted[0] run function statscraft:rank/row_loop
