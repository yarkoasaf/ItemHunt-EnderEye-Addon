# Run as a player: /function item_hunt_portals_addon:debug
tellraw @s ["",{"text":"== Portals debug ==","color":"light_purple","bold":true}]
tellraw @s ["",{"text":"Tus puntos: ","color":"gray"},{"score":{"name":"@s","objective":"item_hunt_rankeds"},"color":"yellow"}]
tellraw @s ["",{"text":"Nether  block=","color":"gray"},{"score":{"name":"block_nether","objective":"item_hunt_portals"},"color":"yellow"},{"text":" need=","color":"gray"},{"score":{"name":"need_nether","objective":"item_hunt_portals"},"color":"yellow"},{"text":" mode=","color":"gray"},{"score":{"name":"mode_nether","objective":"item_hunt_portals"},"color":"yellow"},{"text":" puedes=","color":"gray"},{"score":{"name":"@s","objective":"ph_can_n"},"color":"yellow"}]
tellraw @s ["",{"text":"End     block=","color":"gray"},{"score":{"name":"block_end","objective":"item_hunt_portals"},"color":"yellow"},{"text":" need=","color":"gray"},{"score":{"name":"need_end","objective":"item_hunt_portals"},"color":"yellow"},{"text":" mode=","color":"gray"},{"score":{"name":"mode_end","objective":"item_hunt_portals"},"color":"yellow"},{"text":" puedes=","color":"gray"},{"score":{"name":"@s","objective":"ph_can_e"},"color":"yellow"}]
tellraw @s ["",{"text":"heartbeat (debe SUBIR): ","color":"gray"},{"score":{"name":"heartbeat","objective":"item_hunt_portals"},"color":"yellow"}]
scoreboard players set @s ph_near 0
execute if dimension minecraft:overworld run function item_hunt_portals_addon:scan_nether
execute if dimension minecraft:overworld run function item_hunt_portals_addon:scan_end
tellraw @s ["",{"text":"portal a <=6 bloques (1=si): ","color":"gray"},{"score":{"name":"@s","objective":"ph_near"},"color":"yellow"}]
execute if dimension minecraft:overworld run tellraw @s [{"text":"dimension: Overworld","color":"aqua"}]
execute if dimension minecraft:the_nether run tellraw @s [{"text":"dimension: Nether","color":"aqua"}]
execute if dimension minecraft:the_end run tellraw @s [{"text":"dimension: End","color":"aqua"}]
