# ItemHunt-Portals-Addon load.
# Notifica a Item Hunt que este addon esta instalado (handshake).
scoreboard objectives add ITEM_HUNT_ADDONS dummy
scoreboard players set portals ITEM_HUNT_ADDONS 1

# Objetivo de puntos del datapack principal (defensivo, por si carga antes).
scoreboard objectives add item_hunt_rankeds dummy

# Config del addon (solo del addon). Los defaults se ponen SOLO si no existen,
# asi la config elegida sobrevive a /reload.
scoreboard objectives add item_hunt_portals dummy
# Objetivos temporales por-jugador (cada variable por-jugador necesita su propio objetivo).
scoreboard objectives add ph_cd dummy
scoreboard objectives add ph_can_n dummy
scoreboard objectives add ph_can_e dummy
scoreboard objectives add ph_near dummy
scoreboard objectives add ph_px dummy
scoreboard objectives add ph_py dummy
scoreboard objectives add ph_pz dummy
scoreboard objectives add ph_haspos dummy
# block_nether / block_end: 1 = ON (bloqueado), 0 = OFF. Default ON ambos.
execute unless score block_nether item_hunt_portals matches -2147483648.. run scoreboard players set block_nether item_hunt_portals 1
execute unless score block_end item_hunt_portals matches -2147483648.. run scoreboard players set block_end item_hunt_portals 1
# need_nether / need_end: puntos NECESARIOS. Se entra con MAS de este valor.
execute unless score need_nether item_hunt_portals matches -2147483648.. run scoreboard players set need_nether item_hunt_portals 20
execute unless score need_end item_hunt_portals matches -2147483648.. run scoreboard players set need_end item_hunt_portals 40
# mode_nether / mode_end: 1 = Por Jugador, 2 = Al menos un Jugador. Default Por Jugador.
execute unless score mode_nether item_hunt_portals matches -2147483648.. run scoreboard players set mode_nether item_hunt_portals 1
execute unless score mode_end item_hunt_portals matches -2147483648.. run scoreboard players set mode_end item_hunt_portals 1

# One-time pool-sync latches (0 = not yet fired). Persist across reloads so each
# dimension announcement + pool bump happens only once.
execute unless score done_nether item_hunt_portals matches -2147483648.. run scoreboard players set done_nether item_hunt_portals 0
execute unless score done_end item_hunt_portals matches -2147483648.. run scoreboard players set done_end item_hunt_portals 0

# contador para throttling de los avisos de proximidad
scoreboard players set wtick item_hunt_portals 0

tellraw @a ["",{"text":"[Item Hunt Portals] ","color":"light_purple"},{"text":"Addon cargado. Config: ","color":"gray"},{"text":"/function item_hunt_portals_addon:config/open","color":"light_purple","underlined":true,"clickEvent":{"action":"run_command","value":"/function item_hunt_portals_addon:config/open"},"hoverEvent":{"action":"show_text","contents":"Abrir configuracion de Portals"}}]
