# Fires ONCE: first time a player has enough points for the Nether (Nether gated).
# Raise the Item Hunt pool to include Nether items (only if currently lower).
execute if score dimension item_hunt_config matches ..1 run scoreboard players set dimension item_hunt_config 2
# Announce to everyone, naming one qualifying player.
tag @a remove ph_q
execute as @a if score @s item_hunt_rankeds > need_nether item_hunt_portals run tag @s add ph_q
execute as @a[tag=ph_q,limit=1] run tellraw @a ["",{"text":"[Item Hunt] ","color":"aqua"},{"text":"¡","color":"gold"},{"selector":"@s","color":"gold"},{"text":" consiguió suficientes puntos para entrar al Nether! ","color":"gold"},{"text":"Se actualiza la pool a items del Nether.","color":"light_purple"}]
tag @a remove ph_q
# Latch so this never fires again.
scoreboard players set done_nether item_hunt_portals 1
