# Macro: set_mode_nether {v:1|2}  (1=Por Jugador, 2=Al menos un Jugador)
$scoreboard players set mode_nether item_hunt_portals $(v)
function item_hunt_portals_addon:config/open
