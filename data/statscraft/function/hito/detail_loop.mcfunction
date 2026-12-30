# Interno: botón de la parte hp[0] (lo que lleva @s en hm[0]) y sigue (recursivo)
data modify storage statscraft:tmp stat set value {f:"n"}
data modify storage statscraft:tmp stat.f set from storage statscraft:tmp hp[0].f
# Meta revelada de esta parte -> tmp hg (si alguien ya completó el hito)
data remove storage statscraft:tmp hg
execute if data storage statscraft:tmp h.reveal store result score #hgoal sc.calc run data get storage statscraft:tmp hp[0].g
execute if data storage statscraft:tmp h.reveal run function statscraft:hito/goal
scoreboard players set #v sc.calc 0
execute store result score #v sc.calc run data get storage statscraft:tmp hm[0].v
data modify storage statscraft:tmp r set value {d:0b}
data modify storage statscraft:tmp r.d set from storage statscraft:tmp hm[0].d
function statscraft:fmt/run
function statscraft:hito/suffix
scoreboard players add #hc sc.calc 1
data modify storage statscraft:tmp hb set value {}
execute store result storage statscraft:tmp hb.v int 1 run scoreboard players get #hc sc.calc
function statscraft:hito/detail_button with storage statscraft:tmp hb
data modify storage statscraft:tmp ui.actions[-1].label.extra[0].text set from storage statscraft:tmp hp[0].n
data modify storage statscraft:tmp ui.actions[-1].label.extra[2].text set from storage statscraft:tmp r.s
execute if data storage statscraft:tmp r{d:1b} run data modify storage statscraft:tmp ui.actions[-1].label.extra[2].color set value "green"
# Lo que le falta a @s (solo si la meta ya se reveló y la parte tiene lista): al pasar el mouse
execute if data storage statscraft:tmp hm[0].miss[0] run function statscraft:hito/missing_tip with storage statscraft:tmp hm[0]
data remove storage statscraft:tmp hp[0]
data remove storage statscraft:tmp hm[0]
execute if data storage statscraft:tmp hp[0] run function statscraft:hito/detail_loop
