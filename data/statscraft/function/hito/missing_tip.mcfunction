# Interno: {missn}. El tooltip del último botón pasa a ser la lista de lo que le falta a @s (hm[0].miss)
$data modify storage statscraft:tmp ui.actions[-1].tooltip set value {text:"",color:"white",extra:[{text:"Te falta ($(missn)):\n",color:"gold"},{text:"",extra:[]},{text:"\n\nToca para ver el ranking",color:"gray"}]}
data modify storage statscraft:tmp ui.actions[-1].tooltip.extra[1].extra set from storage statscraft:tmp hm[0].miss
execute if data storage statscraft:tmp hm[0].more run function statscraft:hito/missing_more with storage statscraft:tmp hm[0]
