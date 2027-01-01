# Contributing

**English** · [Deutsch](CONTRIBUTING.de.md)

Thank you for helping! Problems and ideas for a program belong to its project. This repository only contains what Home Assistant needs to install it. Security problems: see [SECURITY.md](SECURITY.md).

- Code, comments, commits and pull requests are in English.
- Documents and the texts of the options exist in English and German.
- `bash test.sh` has to pass. It needs `curl` and `jq`.

## An app

Each app has a folder that is called like its project on GitHub, in lower case:

| File | For |
| --- | --- |
| `config.yaml` | `slug` is the name of the folder, `url` the project on GitHub, `image` its Docker image on ghcr.io for `amd64` and `arm64`, `version` the tag of the image. Write these four values in double quotes. |
| `README.md` | short description in the store |
| `DOCS.md` | instructions, with a link to the German ones at the top |
| `CHANGELOG.md` | starts with a section for the current version, such as `## 1.2.3` |
| `translations/en.yaml`, `translations/de.yaml` | texts of the options |
| `icon.png` | square, 128 pixels or more |
| `apparmor.txt` | optional: what the app may do, as an AppArmor profile. Home Assistant gives one point more for it in the security rating |

Add it to the tables in `README.md` and `README.de.md` too, and to `setup.sh`.

## New versions

Nobody edits them by hand. The last job of a release in the project calls `announce.yml`:

```yaml
  home-assistant:
    if: github.ref_type == 'tag'
    needs: build # the job that publishes the Docker image
    permissions:
      contents: read
    uses: gbomacfly/ha-apps/.github/workflows/announce.yml@main
    secrets:
      HA_APPS_KEY: ${{ secrets.HA_APPS_KEY }}
```

It runs `update.sh`, which checks the image, writes the version and takes the changelog from the project.

This project follows the [Contributor Covenant](CODE_OF_CONDUCT.md).
