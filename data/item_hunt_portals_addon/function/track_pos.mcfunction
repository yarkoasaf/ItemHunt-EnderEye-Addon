# Store the player's current (floored) Overworld coords as their safe fallback.
execute store result score @s ph_px run data get entity @s Pos[0] 1
execute store result score @s ph_py run data get entity @s Pos[1] 1
execute store result score @s ph_pz run data get entity @s Pos[2] 1
scoreboard players set @s ph_haspos 1
