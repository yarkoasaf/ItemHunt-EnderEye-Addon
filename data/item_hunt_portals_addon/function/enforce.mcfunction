# Runs as each non-spectator player, positioned at them.
# Nether/End are configured independently:
#   block_nether / block_end : 1 = ON (blocked), 0 = OFF
#   mode_nether  / mode_end   : 1 = Por Jugador, 2 = Al menos un Jugador

# Ensure the per-player message cooldown exists, then tick it down.
scoreboard players add @s ph_cd 0
execute if score @s ph_cd matches 1.. run scoreboard players remove @s ph_cd 1

# --- Track last safe Overworld position (not while standing in a portal block) ---
execute if dimension minecraft:overworld unless block ~ ~ ~ minecraft:nether_portal unless block ~ ~ ~ minecraft:end_portal run function item_hunt_portals_addon:track_pos

# --- Can this player enter each dimension? ph_can_n / ph_can_e (1=yes) ---
scoreboard players set @s ph_can_n 0
scoreboard players set @s ph_can_e 0
# Por Jugador: based on the player's own points.
execute if score mode_nether item_hunt_portals matches 1 if score @s item_hunt_rankeds > need_nether item_hunt_portals run scoreboard players set @s ph_can_n 1
execute if score mode_end item_hunt_portals matches 1 if score @s item_hunt_rankeds > need_end item_hunt_portals run scoreboard players set @s ph_can_e 1
# Al menos un Jugador: open for all if anyone qualifies.
execute if score mode_nether item_hunt_portals matches 2 if score any_nether item_hunt_portals matches 1 run scoreboard players set @s ph_can_n 1
execute if score mode_end item_hunt_portals matches 2 if score any_end item_hunt_portals matches 1 run scoreboard players set @s ph_can_e 1

# --- HARD BLOCK: already inside a blocked dimension -> teleport back + message ---
execute if dimension minecraft:the_nether if score block_nether item_hunt_portals matches 1 unless score @s ph_can_n matches 1 run function item_hunt_portals_addon:kick_nether
execute if dimension minecraft:the_end if score block_end item_hunt_portals matches 1 unless score @s ph_can_e matches 1 run function item_hunt_portals_addon:kick_end

# --- WARN: near a portal in the Overworld -> actionbar (throttled every 4 ticks) ---
execute if score wtick item_hunt_portals matches 0 if dimension minecraft:overworld if score block_nether item_hunt_portals matches 1 unless score @s ph_can_n matches 1 run function item_hunt_portals_addon:warn_nether
execute if score wtick item_hunt_portals matches 0 if dimension minecraft:overworld if score block_end item_hunt_portals matches 1 unless score @s ph_can_e matches 1 run function item_hunt_portals_addon:warn_end
