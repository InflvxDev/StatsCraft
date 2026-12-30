# Interno: {missn}. #diff = 0 si la fila es de quien mira
$data modify storage statscraft:tmp line.contents.hover_event set value {action:"show_text",value:{text:"",color:"white",extra:[{text:"Le falta ($(missn)):\n",color:"gold"},{text:"",extra:[]}]}}
$execute if score #diff sc.calc matches 0 run data modify storage statscraft:tmp line.contents.hover_event.value.extra[0].text set value "Te falta ($(missn)):\n"
data modify storage statscraft:tmp line.contents.hover_event.value.extra[1].extra set from storage statscraft:ext missing.miss
execute if data storage statscraft:ext missing.more run function statscraft:hito/row_more with storage statscraft:ext missing
