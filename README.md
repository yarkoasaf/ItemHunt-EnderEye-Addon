# ItemHunt-Portals-Addon

Addon for the **Item Hunt** datapack that unifies progression by gating the
Nether and the End behind Item Hunt points.

## What it does
- If a blocked player ends up in the Nether or the End, they are teleported back
  to their last safe Overworld position and get a chat message.
- While in the Overworld near a portal (~6 blocks), a blocked player sees an
  action bar warning on top of their hotbar.
- The block is temporal: once a player has **more** points than the required
  amount, that dimension opens for them (default: Nether needs >10, End needs >20).

Points come from the main Item Hunt datapack (`item_hunt_rankeds`), so this addon
requires Item Hunt to be installed.

## Config
Run as an operator: `/function item_hunt_portals_addon:config/open`

Nether and End are configured independently:
- **Bloquear el Nether** `[ON] [OFF]`  /  **Bloquear el End** `[ON] [OFF]` (default ON)
- **Puntos para entrar al Nether / el End** `[-] N [+]` (default 10 / 20)
- **Tipo de bloqueo** `[Por Jugador] [Al menos un Jugador]` (default Por Jugador), separately per dimension
  - *Por Jugador*: each player is blocked based on their own points.
  - *Al menos un Jugador*: if any single player qualifies, that dimension opens for everyone (no warnings).

Changes apply instantly. "Necessary points" means you enter with strictly **more** than the shown value.

Debug: `/function item_hunt_portals_addon:debug` prints your live state (points, thresholds, access, heartbeat, portal-proximity).


## Notes
- Spectators are never blocked.
- The teleport-back uses the player's last recorded Overworld position; if one was
  never recorded it falls back to `0 100 0` in the Overworld.
