# Interno: pide a Secret-Milestones los hitos con la estadística activa -> statscraft:ext hitos.
# Si no está instalado, statscraft:ext hitos no existe.
data modify storage statscraft:ext req set value {num:0,p:0}
data modify storage statscraft:ext req.u set from entity @s UUID
data remove storage statscraft:ext hitos
function #statscraft:ext/hitos
