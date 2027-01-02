# Home Assistant apps by gbomacfly

**English** · [Deutsch](README.de.md)

[![CI](https://github.com/gbomacfly/ha-apps/actions/workflows/ci.yml/badge.svg)](https://github.com/gbomacfly/ha-apps/actions/workflows/ci.yml)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

One address for all apps (formerly called add-ons). You need Home Assistant OS on a device with `amd64` or `aarch64`.

| App | |
| --- | --- |
| [WatchYourLAN](watchyourlan) | Shows the devices in your network and notifies you about new ones. [Project](https://github.com/gbomacfly/WatchYourLAN) |
| [groovelint](groovelint) | Finds problems in your music library, tags and sorts it. [Project](https://github.com/gbomacfly/groovelint) |

> [!WARNING]
> **Written by an AI.** The files here, groovelint and the changes in the WatchYourLAN fork were written by an AI
> (Claude, Anthropic). **No human has reviewed the code line by line.** The original WatchYourLAN is by
> [aceberg](https://github.com/aceberg/WatchYourLAN), this does not apply to it. Use at your own risk, see [LICENSE](LICENSE).

## Installation

[![Add the repository to Home Assistant](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Fgbomacfly%2Fha-apps)

1. Click the button. Or open **Settings > Apps > Install app**, choose **Repositories** in the menu at the top right and add `https://github.com/gbomacfly/ha-apps`.
2. Install the app you want and start it.

Home Assistant offers new versions as updates.

## WatchYourLAN from the old address

If you added `https://github.com/gbomacfly/WatchYourLAN` as a repository, you don't have to do anything for now. That app still gets updates, and the [changelog](https://github.com/gbomacfly/WatchYourLAN/blob/main/CHANGELOG.md) will say so in advance before that ends. Home Assistant treats the one from here as a different app with its own, empty database: names, history and settings are not moved. Don't run both at the same time, because they use the same port.

## Integrations

Integrations bring data into Home Assistant as entities. They are not in this repository, because the Marketplace needs one repository for each:

- [WatchYourLAN](https://github.com/gbomacfly/ha-watchyourlan): devices in your network as entities
- [groovelint](https://github.com/gbomacfly/ha-groovelint): problems in your music library and running tasks as entities

## More

Problems with a program belong to its project, problems with the app itself to the [issues here](https://github.com/gbomacfly/ha-apps/issues).

[Contributing](CONTRIBUTING.md) · [Security](SECURITY.md) · [Accessibility](ACCESSIBILITY.md) · [Code of conduct](CODE_OF_CONDUCT.md)

License: [MIT](LICENSE). It applies to the files here, the programs have their own licenses. WatchYourLAN was created by [aceberg](https://github.com/aceberg/WatchYourLAN), its icon is by [Freepik from Flaticon](https://www.flaticon.com/free-icons/access-point).
