# groovelint

*Deutsche Anleitung: [Home Assistant](https://github.com/gbomacfly/groovelint/blob/main/docs/GUIDE.de.md#home-assistant)*

## Setup

1. Your music has to be in the folder `media` or `share` of Home Assistant. Add a network drive under **Settings > System > Storage** with the usage **Media**. If it is called `music` there, its folder is `/media/music`.
2. Enter the folders under **Configuration** and start the app.
3. Click **Open Web UI**. To have it in the sidebar, turn on **Show in sidebar**.

groovelint scans the folders and then lists what it has found. Everything else is explained in the [guide](https://gbomacfly.github.io/groovelint/).

## Changing files

groovelint changes nothing until you allow it there under **Settings → Rules and files**, for each folder. Every change has a preview and can be undone.

## Good to know

- **Login:** You need no password in groovelint, because you are logged in to Home Assistant already. Only administrators see the app.
- **Port:** Port 3230 is closed. If you open it under **Configuration > Network**, for example for MCP, everyone in your network can use groovelint. Set a password in groovelint under **Settings → Login** before. Never make this port reachable from the internet.
- **Integration:** [ha-groovelint](https://github.com/gbomacfly/ha-groovelint) shows problems and running tasks as entities. It finds this app by itself.
- **Data:** The database and settings are part of the Home Assistant backups, your music is not. The app is stopped for a moment during a backup.

## Help

Please report problems on [GitHub](https://github.com/gbomacfly/groovelint/issues).

groovelint is released under the Apache-2.0 license. All code was written by an AI (Claude, Anthropic) and has not been reviewed line by line by a human.
