# Build coords from the stored scores, then macro-teleport in the Overworld.
execute store result storage item_hunt_portals:tmp x double 1 run scoreboard players get @s ph_px
execute store result storage item_hunt_portals:tmp y double 1 run scoreboard players get @s ph_py
execute store result storage item_hunt_portals:tmp z double 1 run scoreboard players get @s ph_pz
function item_hunt_portals_addon:tp_back_macro with storage item_hunt_portals:tmp
