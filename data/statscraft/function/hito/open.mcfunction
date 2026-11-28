# Interno: botón de un hito (#hn = 100000 + número*1000 + parte)
#   parte 0 = el hito: si pide una sola cosa va directo a su ranking; si pide varias, a la lista de partes
#   parte p+1 = ranking de la parte p
scoreboard players remove #hn sc.calc 100000
scoreboard players operation #hq sc.calc = #hn sc.calc
scoreboard players operation #hq sc.calc %= #1000 sc.calc
scoreboard players operation #hn sc.calc /= #1000 sc.calc
function statscraft:hito/fetch
execute unless data storage statscraft:ext hitos run return run function statscraft:hito/missing
execute store result storage statscraft:ext req.num int 1 run scoreboard players get #hn sc.calc
data remove storage statscraft:tmp h
function statscraft:hito/pick with storage statscraft:ext req
# El admin lo desactivó mientras estaba abierto: vuelve a la lista
execute unless data storage statscraft:tmp h run return run function statscraft:hito/list
execute store result score #hk sc.calc run data get storage statscraft:tmp h.parts
scoreboard players operation #hbase sc.calc = #hn sc.calc
scoreboard players operation #hbase sc.calc *= #1000 sc.calc
scoreboard players add #hbase sc.calc 100000
execute if score #hq sc.calc matches 0 if score #hk sc.calc matches 1 run scoreboard players set #hq sc.calc 1
execute if score #hq sc.calc matches 0 run return run function statscraft:hito/detail
scoreboard players remove #hq sc.calc 1
execute if score #hq sc.calc >= #hk sc.calc run return run function statscraft:hito/detail
function statscraft:hito/rank
