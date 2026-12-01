# Interno: hito tmp h que pide varias cosas: un botón por parte con lo que lleva @s, y al tocarlo su ranking
function #statscraft:ext/me
data modify storage statscraft:tmp ui set value {type:"minecraft:multi_action",title:{text:"",color:"#FF7A7A",bold:true},body:[{type:"minecraft:plain_message",width:400,contents:{text:"",color:"white"}},{type:"minecraft:plain_message",width:400,contents:[{text:"Toca una para ver su ranking. Al lado va lo que llevas; la meta de cada una es ",color:"gray"},{text:"???",color:"light_purple",bold:true}]}],columns:2,pause:false,after_action:"wait_for_response",actions:[],exit_action:{label:"Volver",action:{type:"minecraft:run_command",command:"trigger statscraft set 2"}}}
function statscraft:hito/title with storage statscraft:tmp h
data modify storage statscraft:tmp ui.body[0].contents.text set from storage statscraft:tmp h.need
execute if data storage statscraft:tmp h.reveal run data modify storage statscraft:tmp ui.body[1].contents set value [{text:"Toca una para ver su ranking. Al lado va lo que llevas y su meta, que se reveló cuando alguien completó este hito.",color:"gray"}]
data modify storage statscraft:tmp hp set from storage statscraft:tmp h.parts
data modify storage statscraft:tmp hm set from storage statscraft:ext me
scoreboard players operation #hc sc.calc = #hbase sc.calc
execute if data storage statscraft:tmp hp[0] run function statscraft:hito/detail_loop
function statscraft:rank/show with storage statscraft:tmp
