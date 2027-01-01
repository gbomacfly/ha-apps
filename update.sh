#!/usr/bin/env bash
# Brings an app up to a new version of its project: the version in config.yaml and the
# changelog that Home Assistant shows before an update.
# Usage: update.sh <app> <version>, for example update.sh watchyourlan 2.28.0
set -euo pipefail
cd "$(dirname "$0")"
app=$1 version=${2#v}
config=$app/config.yaml

if [[ ! -f $config ]]; then
    echo "::notice::there is no app $app here yet"
    exit 0
fi
if [[ ! $version =~ ^[0-9]+(\.[0-9]+)+$ ]]; then
    echo "$version is not a version for an app"
    exit 0
fi
value() { sed -n "s/^$1: *\"\(.*\)\"$/\1/p" "$config"; }
there=$(value version)
if [[ $(printf '%s\n' "$there" "$version" | sort -V | tail -n 1) == "$there" ]]; then
    echo "$app has $there already"
    exit 0
fi

# Home Assistant offers the update as soon as the version is here, so the image has to be there
image=$(value image)
token=$(curl -fsS "https://ghcr.io/token?scope=repository:${image#ghcr.io/}:pull" | jq -r .token)
manifest=$(curl -fsS -H "Authorization: Bearer $token" \
    -H 'Accept: application/vnd.oci.image.index.v1+json, application/vnd.docker.distribution.manifest.list.v2+json' \
    "https://ghcr.io/v2/${image#ghcr.io/}/manifests/$version")
for arch in amd64 arm64; do
    jq -e --arg a $arch 'any(.manifests[]; .platform.architecture == $a)' <<<"$manifest" >/dev/null || {
        echo "::error::$image:$version has no image for $arch"
        exit 1
    }
done

# The section of the version, whether the project calls it "## [1.2.3]" or "## [Fork 1.2.3]"
project=$(value url)
notes=$(curl -fsS "https://raw.githubusercontent.com/${project#https://github.com/}/v$version/CHANGELOG.md" |
    awk -v version="$version" '
        /^## / { found = 0; n = split($0, word, /[^0-9.]+/); for (i = 1; i <= n; i++) if (word[i] == version) found = 1; next }
        found' | sed -e '/./,$!d')
if [[ -z $notes ]]; then
    echo "::error::the changelog of $project has no entry for $version"
    exit 1
fi

log=$app/CHANGELOG.md
new=$(mktemp)
# by environment, because -v would change backslashes in the notes
notes=$notes awk -v version="$version" '
    !done && /^## / { print "## " version "\n\n" ENVIRON["notes"] "\n"; done = 1 }
    { print }' "$log" >"$new"
cat "$new" >"$log"
rm "$new"
sed -i.bak "s/^version: .*/version: \"$version\"/" "$config"
rm "$config.bak"
echo "$app $there -> $version"
