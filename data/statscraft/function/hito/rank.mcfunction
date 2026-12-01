# Interno: ranking de la parte #hq del hito tmp h. Los valores los manda Secret-Milestones
# (también de los desconectados); se ordenan y se muestran igual que las demás stats.
execute store result storage statscraft:ext req.p int 1 run scoreboard players get #hq sc.calc
data remove storage statscraft:ext values
function #statscraft:ext/values
execute unless data storage statscraft:ext values run return run function statscraft:hito/missing

# La "stat" que dibuja rank/render: título, parte, formato, Actualizar y Volver
data modify storage statscraft:tmp hb set value {}
data modify storage statscraft:tmp hb.num set from storage statscraft:tmp h.num
execute store result storage statscraft:tmp hb.p int 1 run scoreboard players get #hq sc.calc
scoreboard players operation #hc sc.calc = #hbase sc.calc
scoreboard players add #hc sc.calc 1
scoreboard players operation #hc sc.calc += #hq sc.calc
execute store result storage statscraft:tmp hb.v int 1 run scoreboard players get #hc sc.calc
# Volver: a la lista de partes, o a la de hitos si pide una sola cosa
execute store result storage statscraft:tmp hb.b int 1 run scoreboard players get #hbase sc.calc
execute if score #hk sc.calc matches 1 run data modify storage statscraft:tmp hb.b set value 2
data modify storage statscraft:tmp stat set value {n:"",col:"#FF7A7A",c:"",f:"n",cmd:"",hito:1b,back:"",need:""}
function statscraft:hito/rank_stat with storage statscraft:tmp hb
data modify storage statscraft:tmp stat.need set from storage statscraft:tmp h.need
# Meta revelada (alguien ya completó el hito: h.reveal) -> tmp hg; si no, sigue en ???
data remove storage statscraft:tmp hg
execute if data storage statscraft:tmp h.reveal run function statscraft:hito/goal

# Nombre de quien mira (para resaltarlo)
data modify storage statscraft:tmp me set value ""
data modify storage statscraft:tmp a set value {}
data modify storage statscraft:tmp a.u set from entity @s UUID
function statscraft:rank/me with storage statscraft:tmp a

data modify storage statscraft:tmp sorted set value []
data modify storage statscraft:tmp queue set from storage statscraft:ext values
execute if data storage statscraft:tmp queue[0] run function statscraft:hito/collect
function statscraft:rank/render
