# Home-Assistant-Apps von gbomacfly

[English](README.md) · **Deutsch**

[![CI](https://github.com/gbomacfly/ha-apps/actions/workflows/ci.yml/badge.svg)](https://github.com/gbomacfly/ha-apps/actions/workflows/ci.yml)
[![Lizenz](https://img.shields.io/badge/Lizenz-MIT-blue.svg)](LICENSE)

Eine Adresse für alle Apps (früher Add-ons genannt). Du brauchst Home Assistant OS auf einem Gerät mit `amd64` oder `aarch64`.

| App | |
| --- | --- |
| [WatchYourLAN](watchyourlan) | Zeigt die Geräte in deinem Netzwerk und meldet neue. [Projekt](https://github.com/gbomacfly/WatchYourLAN) |
| [groovelint](groovelint) | Findet Probleme in deiner Musiksammlung, taggt und sortiert sie. [Projekt](https://github.com/gbomacfly/groovelint) |

> [!WARNING]
> **Von einer KI geschrieben.** Die Dateien hier, groovelint und die Änderungen im Fork von WatchYourLAN hat eine KI
> geschrieben (Claude, Anthropic). **Kein Mensch hat den Code Zeile für Zeile geprüft.** Das ursprüngliche WatchYourLAN
> stammt von [aceberg](https://github.com/aceberg/WatchYourLAN), dafür gilt das nicht. Nutzung auf eigene Gefahr, siehe [LICENSE](LICENSE).

## Installation

[![Repository zu Home Assistant hinzufügen](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Fgbomacfly%2Fha-apps)

1. Klicke auf den Knopf. Oder öffne in den Einstellungen die Apps, klicke auf **App installieren**, wähle oben rechts im Menü **Repositories** und füge `https://github.com/gbomacfly/ha-apps` hinzu.
2. Installiere die gewünschte App und starte sie.

Neue Versionen bietet Home Assistant als Update an.

## WatchYourLAN von der alten Adresse

Hast du `https://github.com/gbomacfly/WatchYourLAN` als Repository hinzugefügt, musst du vorerst nichts tun. Diese App bekommt weiterhin Updates. Bevor das endet, steht es rechtzeitig im [Changelog](https://github.com/gbomacfly/WatchYourLAN/blob/main/CHANGELOG.de.md). Die App von hier ist für Home Assistant eine andere, mit eigener, leerer Datenbank: Namen, Verlauf und Einstellungen werden nicht übernommen. Lass nicht beide gleichzeitig laufen, denn sie verwenden denselben Port.

## Integrationen

Integrationen bringen Daten als Entitäten nach Home Assistant. Sie liegen nicht in diesem Repository, weil der Marketplace für jede ein eigenes braucht:

- [WatchYourLAN](https://github.com/gbomacfly/ha-watchyourlan/blob/main/README.de.md): Geräte in deinem Netzwerk als Entitäten
- [groovelint](https://github.com/gbomacfly/ha-groovelint/blob/main/README.de.md): Probleme in deiner Musiksammlung und laufende Aufgaben als Entitäten

## Mehr

Probleme mit einem Programm gehören zu seinem Projekt, Probleme mit der App selbst in die [Issues hier](https://github.com/gbomacfly/ha-apps/issues).

[Mitmachen](CONTRIBUTING.de.md) · [Sicherheit](SECURITY.de.md) · [Barrierefreiheit](ACCESSIBILITY.de.md) · [Verhaltenskodex](CODE_OF_CONDUCT.de.md)

Lizenz: [MIT](LICENSE). Sie gilt für die Dateien hier, die Programme haben ihre eigenen Lizenzen. WatchYourLAN stammt von [aceberg](https://github.com/aceberg/WatchYourLAN), sein Icon ist von [Freepik von Flaticon](https://www.flaticon.com/free-icons/access-point).
