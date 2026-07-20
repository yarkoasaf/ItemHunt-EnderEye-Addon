# Blocked from the Nether: message (rate-limited) then teleport back to Overworld.
execute if score @s ph_cd matches ..0 run tellraw @s ["",{"text":"[Item Hunt] ","color":"aqua"},{"text":"No puedes entrar al Nether, necesitas más de ","color":"red"},{"score":{"name":"need_nether","objective":"item_hunt_portals"},"color":"yellow","bold":true},{"text":" puntos en Item Hunt","color":"red"}]
scoreboard players set @s ph_cd 60
function item_hunt_portals_addon:tp_back
