# Interno: al valor r.s le sigue " / meta" (??? si nadie completó el hito todavía; si no, tmp hg), o
# "✔ Completado" si llegó (r.d)
execute if data storage statscraft:tmp r{d:1b} run return run data modify storage statscraft:tmp r.s set value "✔ Completado"
data modify storage statscraft:tmp r.g set value "???"
execute if data storage statscraft:tmp hg run data modify storage statscraft:tmp r.g set from storage statscraft:tmp hg
function statscraft:hito/suffix_run with storage statscraft:tmp r
