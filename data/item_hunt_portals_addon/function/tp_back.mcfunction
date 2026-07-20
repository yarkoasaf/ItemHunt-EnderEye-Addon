# Teleport @s back to their stored Overworld position. If we never recorded one
# (rare: player somehow started outside the Overworld), fall back to 0 100 0.
execute if score @s ph_haspos matches 1 run function item_hunt_portals_addon:tp_back_do
execute unless score @s ph_haspos matches 1 in minecraft:overworld run tp @s 0 100 0
