# Interno: lo propio del ranking de un hito (lo llama rank/render)
data modify storage statscraft:tmp ui.exit_action.action set value {type:"minecraft:run_command",command:""}
data modify storage statscraft:tmp ui.exit_action.action.command set from storage statscraft:tmp stat.back
data modify storage statscraft:tmp ui.body append value {type:"minecraft:plain_message",width:340,contents:[{text:"",color:"white"},{text:"  ·  meta: ",color:"dark_gray"},{text:"???",color:"light_purple",bold:true}]}
data modify storage statscraft:tmp ui.body[-1].contents[0].text set from storage statscraft:tmp stat.need
# Alguien ya lo completó: la meta se ve, en dorado
execute if data storage statscraft:tmp hg run data modify storage statscraft:tmp ui.body[-1].contents[2].color set value "gold"
execute if data storage statscraft:tmp hg run data modify storage statscraft:tmp ui.body[-1].contents[2].text set from storage statscraft:tmp hg
