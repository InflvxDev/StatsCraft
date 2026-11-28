# Interno: @s usó /trigger statscraft
execute store result storage statscraft:tmp args.v int 1 run scoreboard players get @s statscraft
scoreboard players set @s statscraft 0
scoreboard players enable @s statscraft
execute if data storage statscraft:tmp args{v:1} run return run dialog show @s statscraft:menu
# Hitos secretos (necesitan Secret-Milestones)
execute if data storage statscraft:tmp args{v:2} run return run function statscraft:hito/list
execute store result score #hn sc.calc run data get storage statscraft:tmp args.v
execute if score #hn sc.calc matches 100000.. run return run function statscraft:hito/open
function statscraft:rank/open with storage statscraft:tmp args
