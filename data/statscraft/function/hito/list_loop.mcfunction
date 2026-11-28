# Interno: botón del hito hq[0] y sigue (recursivo). Valor del botón: 100000 + número*1000
data modify storage statscraft:tmp hb set value {}
data modify storage statscraft:tmp hb.num set from storage statscraft:tmp hq[0].num
data modify storage statscraft:tmp hb.atlas set from storage statscraft:tmp hq[0].atlas
data modify storage statscraft:tmp hb.sprite set from storage statscraft:tmp hq[0].sprite
execute store result score #hbase sc.calc run data get storage statscraft:tmp hq[0].num
scoreboard players operation #hbase sc.calc *= #1000 sc.calc
scoreboard players add #hbase sc.calc 100000
execute store result storage statscraft:tmp hb.v int 1 run scoreboard players get #hbase sc.calc
function statscraft:hito/list_button with storage statscraft:tmp hb
data modify storage statscraft:tmp ui.actions[-1].tooltip.text set from storage statscraft:tmp hq[0].need
execute if data storage statscraft:tmp hq[0].got run data modify storage statscraft:tmp ui.actions[-1].label.extra append value {text:" ✔",color:"green"}
data remove storage statscraft:tmp hq[0]
execute if data storage statscraft:tmp hq[0] run function statscraft:hito/list_loop
