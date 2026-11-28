# Interno: {num, atlas, sprite, v}
$data modify storage statscraft:tmp ui.actions append value {width:190,label:{text:"",extra:[{type:"object",object:"atlas",atlas:"$(atlas)",sprite:"$(sprite)"},{text:" Hito Secreto #$(num)",color:"#FF7A7A"}]},tooltip:{text:"",color:"gray"},action:{type:"minecraft:run_command",command:"trigger statscraft set $(v)"}}
