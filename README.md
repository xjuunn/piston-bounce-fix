[简体中文](README_zh.md)

# Piston Bounce Fix

![Piston Bounce Fix](assets/icon.png)

A Fabric mod for Minecraft 26.3 and later that fixes the vanilla bug where a piston fails to launch players standing on a slime block.

## What it fixes

On Minecraft 26.3 and later, a player standing on a slime block that is pushed by a piston is not launched. The player stays on the block instead of bouncing.

The bug triggers more often on multiplayer servers and on connections with higher latency.

## Requirements

- Minecraft 26.3 or newer
- Fabric Loader 0.19.5 or newer
- Fabric API

## Installation

Pick the jar that matches your Minecraft version, for example `piston-bounce-fix-fabric-1.0.1-mc26.4.jar` for Minecraft 26.4.

Server:

1. Download the `piston-bounce-fix` jar for your server's Minecraft version.
2. Place it in the `mods` folder of your server.
3. Restart the server.

Client / Singleplayer:

1. Download the `piston-bounce-fix` jar for your Minecraft version.
2. Place it in the `mods` folder of your client.
3. Launch the game. The client install is required to use the mod in singleplayer worlds; when playing on a server that already has the mod installed, clients do not need it.