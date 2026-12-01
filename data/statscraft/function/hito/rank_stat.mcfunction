# Interno: {num, p, v, b}
$data modify storage statscraft:tmp stat.n set value "Hito Secreto #$(num)"
$data modify storage statscraft:tmp stat.c set from storage statscraft:tmp h.parts[$(p)].n
$data modify storage statscraft:tmp stat.f set from storage statscraft:tmp h.parts[$(p)].f
$execute store result score #hgoal sc.calc run data get storage statscraft:tmp h.parts[$(p)].g
$data modify storage statscraft:tmp stat.cmd set value "trigger statscraft set $(v)"
$data modify storage statscraft:tmp stat.back set value "trigger statscraft set $(b)"
