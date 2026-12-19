#!/usr/bin/env bash
# Picks the version of this release: pick-version.sh <checkout of the app's code>
#
# The numbering itself is done by the app's own .github/release/version.sh (YYYY.MM.N, from git tags).
# Releases published here have no tag in the private repository (SHELF_RLS_TOKEN has read-only access to the code), so the newest
# one is first added to the local checkout as a tag on the commit it was built from (source-commit.txt).
#
# Sets VERSION, VERSION_CODE and SOURCE_COMMIT for the next steps and writes $RUNNER_TEMP/release-notes.md.
set -euo pipefail
SOURCE="$1"

# A failed request must stop the release; only an empty list means "nothing published yet".
TAGS="$(gh release list --repo "$GITHUB_REPOSITORY" --limit 1000 --json tagName --jq '.[].tagName')"
LATEST="$(grep -E '^[0-9]{4}\.[0-9]{2}\.[0-9]+$' <<< "$TAGS" | sort -V | tail -1 || true)"

if [ -n "$LATEST" ] && ! git -C "$SOURCE" rev-parse -q --verify "refs/tags/$LATEST" > /dev/null; then
    COMMIT="$(gh release download "$LATEST" --repo "$GITHUB_REPOSITORY" --pattern source-commit.txt --output -)"
    if ! [[ "$COMMIT" =~ ^[0-9a-f]{40}$ ]] || ! git -C "$SOURCE" cat-file -e "$COMMIT^{commit}" 2> /dev/null; then
        echo "::error::The commit release $LATEST was built from is not in the app's history."
        exit 1
    fi
    git -C "$SOURCE" tag "$LATEST" "$COMMIT"
fi

OUT="$(cd "$SOURCE" && bash .github/release/version.sh)"
VERSION="$(sed -n 1p <<< "$OUT")"
VERSION_CODE="$(sed -n 2p <<< "$OUT")"
echo "Version: $VERSION (versionCode $VERSION_CODE)"
{
    echo "VERSION=$VERSION"
    echo "VERSION_CODE=$VERSION_CODE"
    echo "SOURCE_COMMIT=$(git -C "$SOURCE" rev-parse HEAD)"
} >> "$GITHUB_ENV"

# Release notes = tag message without its first line ("Release <version>").
git -C "$SOURCE" tag -l --format='%(contents)' "$VERSION" | tail -n +3 > "$RUNNER_TEMP/release-notes.md"
