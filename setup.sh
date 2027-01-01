#!/usr/bin/env bash
# Once for each new project, on the computer of the maintainer: gives the projects a key with
# which their releases update the apps here. Can be run again.
set -euo pipefail
repo=gbomacfly/ha-apps
projects=(gbomacfly/WatchYourLAN gbomacfly/groovelint)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
for from in "${projects[@]}"; do
    if grep -q '^HA_APPS_KEY' <<<"$(gh secret list --repo "$from")"; then
        echo "$from: has a key already"
        continue
    fi
    key=$work/${from#*/}
    ssh-keygen -q -t ed25519 -N '' -C "releases of $from" -f "$key"
    gh repo deploy-key add "$key.pub" --repo "$repo" --allow-write --title "releases of $from"
    gh secret set HA_APPS_KEY --repo "$from" <"$key"
done
