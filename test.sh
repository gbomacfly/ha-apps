#!/usr/bin/env bash
# Checks all apps, and tries update.sh with releases that exist.
set -euo pipefail
cd "$(dirname "$0")"
fail() { echo "::error::$1"; exit 1; }

for config in */config.yaml; do
    app=${config%/*}
    version=$(sed -n 's/^version: "\(.*\)"$/\1/p' "$config")
    grep -qx "slug: \"$app\"" "$config" || fail "$app: the slug has to be the name of the folder"
    grep -qx "## $version" "$app/CHANGELOG.md" || fail "$app: CHANGELOG.md has no entry for $version"
    for f in DOCS.md README.md icon.png translations/en.yaml translations/de.yaml; do
        [[ -f $app/$f ]] || fail "$app: $f is missing"
    done
    for f in README.md README.de.md; do
        grep -qF "]($app)" "$f" || fail "$app is missing in $f"
    done
    if [[ -f $app/apparmor.txt ]]; then
        # Home Assistant refuses a file with none or several
        [[ $(grep -c '^profile ' "$app/apparmor.txt") == 1 ]] || fail "$app: apparmor.txt needs exactly one profile"
        if command -v apparmor_parser >/dev/null; then
            apparmor_parser --skip-kernel-load --skip-cache "$app/apparmor.txt" || fail "$app: apparmor.txt has a mistake"
        fi
    fi
    echo "$app $version"
done

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp -r update.sh watchyourlan "$work"
cd "$work"
sed -i.bak 's/^version: .*/version: "2.26.0"/' watchyourlan/config.yaml
printf '# Changelog\n\n## 2.26.0\n\n- Old\n' >watchyourlan/CHANGELOG.md
bash update.sh watchyourlan 2.27.0
grep -qx 'version: "2.27.0"' watchyourlan/config.yaml
[[ $(grep '^## ' watchyourlan/CHANGELOG.md | tr '\n' ' ') == "## 2.27.0 ## 2.26.0 " ]]
# shellcheck disable=SC2016
grep -q '`man watchyourlan`' watchyourlan/CHANGELOG.md
sum=$(cat watchyourlan/config.yaml watchyourlan/CHANGELOG.md | cksum)
bash update.sh watchyourlan 2.26.0
bash update.sh nothing 1.0.0
if bash update.sh watchyourlan 999.0.0 2>/dev/null; then fail "took a version without an image"; fi
[[ $(cat watchyourlan/config.yaml watchyourlan/CHANGELOG.md | cksum) == "$sum" ]] || fail "changed something without an update"
echo "update.sh works"
