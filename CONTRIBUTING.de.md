# Mitmachen

[English](CONTRIBUTING.md) · **Deutsch**

Danke für deine Hilfe! Probleme und Ideen zu einem Programm gehören zu seinem Projekt. In diesem Repository steht nur, was Home Assistant für die Installation braucht. Sicherheitsprobleme: siehe [SECURITY.de.md](SECURITY.de.md).

- Code, Kommentare, Commits und Pull Requests sind auf Englisch.
- Dokumente und die Texte der Optionen gibt es auf Deutsch und Englisch.
- `bash test.sh` muss durchlaufen. Es braucht `curl` und `jq`.

## Eine App

Jede App hat einen Ordner, der wie ihr Projekt auf GitHub heißt, in Kleinbuchstaben:

| Datei | Zweck |
| --- | --- |
| `config.yaml` | `slug` ist der Name des Ordners, `url` das Projekt auf GitHub, `image` sein Docker-Image auf ghcr.io für `amd64` und `arm64`, `version` der Tag des Images. Schreib diese vier Werte in doppelte Anführungszeichen. |
| `README.md` | kurze Beschreibung im Store |
| `DOCS.md` | Anleitung, oben mit einem Link zur deutschen |
| `CHANGELOG.md` | beginnt mit einem Abschnitt für die aktuelle Version, zum Beispiel `## 1.2.3` |
| `translations/en.yaml`, `translations/de.yaml` | Texte der Optionen |
| `icon.png` | quadratisch, mindestens 128 Pixel |
| `apparmor.txt` | freiwillig: was die App darf, als AppArmor-Profil. Home Assistant gibt dafür einen Punkt mehr in der Sicherheitsbewertung |

Trag sie auch in die Tabellen in `README.md` und `README.de.md` ein und in `setup.sh`.

## Neue Versionen

Niemand trägt sie von Hand ein. Der letzte Job eines Releases im Projekt ruft `announce.yml` auf:

```yaml
  home-assistant:
    if: github.ref_type == 'tag'
    needs: build # der Job, der das Docker-Image veröffentlicht
    permissions:
      contents: read
    uses: gbomacfly/ha-apps/.github/workflows/announce.yml@main
    secrets:
      HA_APPS_KEY: ${{ secrets.HA_APPS_KEY }}
```

Er startet `update.sh`. Das prüft das Image, trägt die Version ein und übernimmt das Changelog aus dem Projekt.

Für dieses Projekt gilt der [Contributor Covenant](CODE_OF_CONDUCT.de.md).
