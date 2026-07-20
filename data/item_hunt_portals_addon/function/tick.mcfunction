# Runs every tick (merged into #minecraft:tick alongside Item Hunt).

# Heartbeat: proves the tick loop is running (visible via the debug command).
scoreboard players add heartbeat item_hunt_portals 1

# Throttle counter for the proximity warning scans (every 4 ticks).
scoreboard players add wtick item_hunt_portals 1
execute if score wtick item_hunt_portals matches 4.. run scoreboard players set wtick item_hunt_portals 0

# Mode 2 ("Al menos un Jugador"): does ANY player qualify for each dimension?
# A player qualifies when their Item Hunt points are strictly greater than the
# needed value. If at least one qualifies, that dimension is open for everyone.
scoreboard players set any_nether item_hunt_portals 0
scoreboard players set any_end item_hunt_portals 0
execute as @a if score @s item_hunt_rankeds > need_nether item_hunt_portals run scoreboard players set any_nether item_hunt_portals 1
execute as @a if score @s item_hunt_rankeds > need_end item_hunt_portals run scoreboard players set any_end item_hunt_portals 1

# --- One-time pool sync ---
# The FIRST time a gated dimension unlocks (someone reaches the points), raise the
# Item Hunt pool to include that dimension's items and announce it. Latched by
# done_nether/done_end so each fires exactly once.
#   Nether only if Nether blocking is ON. End only if End blocking is ON.
execute if score done_nether item_hunt_portals matches 0 if score block_nether item_hunt_portals matches 1 if score any_nether item_hunt_portals matches 1 run function item_hunt_portals_addon:pool_open_nether
execute if score done_end item_hunt_portals matches 0 if score block_end item_hunt_portals matches 1 if score any_end item_hunt_portals matches 1 run function item_hunt_portals_addon:pool_open_end

# Per-player enforcement (skip spectators; they can roam freely).
execute as @a[gamemode=!spectator] at @s run function item_hunt_portals_addon:enforce
