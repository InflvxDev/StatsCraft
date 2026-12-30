# Interno: pide lo que le falta al jugador de la fila (r.id) y lo pone al pasar el mouse por ella (line)
data modify storage statscraft:ext req.id set from storage statscraft:tmp r.id
data remove storage statscraft:ext missing
function #statscraft:ext/missing
execute if data storage statscraft:ext missing.miss[0] run function statscraft:hito/row_tip with storage statscraft:ext missing
