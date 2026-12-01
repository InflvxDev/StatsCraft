# Interno: @s abrió "Hitos Secretos" (/trigger statscraft set 2). Un botón por hito activo.
# Nunca sale el nombre de la recompensa: cada uno es "Hito Secreto #N" con el ícono de lo que se pide.
function statscraft:hito/fetch
execute unless data storage statscraft:ext hitos run return run function statscraft:hito/missing
execute unless data storage statscraft:ext hitos[0] run return run function statscraft:hito/none
data modify storage statscraft:tmp ui set value {type:"minecraft:multi_action",title:{text:"Hitos Secretos",color:"#FF5555",bold:true},body:[{type:"minecraft:plain_message",width:400,contents:[{text:"Hitos que reveló el admin. Ves cuánto llevas, pero la meta es un secreto: ",color:"gray"},{text:"???",color:"light_purple",bold:true},{text:"\nCuando alguien completa un hito, su meta se revela para todos.",color:"gray"},{text:"\nToca uno para ver su ranking. ",color:"gray"},{text:"✔",color:"green"},{text:" = ya lo conseguiste.",color:"gray"}]}],columns:2,pause:false,after_action:"wait_for_response",actions:[],exit_action:{label:"Volver",action:{type:"minecraft:show_dialog",dialog:"statscraft:menu"}}}
data modify storage statscraft:tmp hq set from storage statscraft:ext hitos
function statscraft:hito/list_loop
function statscraft:rank/show with storage statscraft:tmp
