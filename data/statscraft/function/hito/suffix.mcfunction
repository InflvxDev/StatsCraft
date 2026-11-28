# Interno: en los hitos la meta es secreta: al valor r.s le sigue " / ???", o "✔ Completado" si llegó (r.d)
execute if data storage statscraft:tmp r{d:1b} run return run data modify storage statscraft:tmp r.s set value "✔ Completado"
function statscraft:hito/suffix_run with storage statscraft:tmp r
