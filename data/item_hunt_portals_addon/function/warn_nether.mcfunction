# Actionbar warning if a nether_portal block is within ~6 blocks.
scoreboard players set @s ph_near 0
function item_hunt_portals_addon:scan_nether
execute if score @s ph_near matches 1 run title @s actionbar ["",{"text":"No puedes entrar al Nether, necesitas más de ","color":"red"},{"score":{"name":"need_nether","objective":"item_hunt_portals"},"color":"yellow","bold":true},{"text":" puntos en Item Hunt","color":"red"}]
