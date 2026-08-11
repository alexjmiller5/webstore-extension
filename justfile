# Standard verbs (see global AGENTS.md): dev / check / build / deploy.

# Load unpacked for local iteration (publishing is CI's job)
dev:
    @echo "chrome://extensions → Developer mode ON → Load unpacked → $(pwd)/extension"
    @echo "(after edits: hit the ↻ reload button on the extension card)"

# Validate the manifest and syntax-check all JS
check:
    jq -e . extension/manifest.json >/dev/null && echo "manifest.json OK"
    for f in extension/*.js; do bun build "$f" --no-bundle --outdir=/tmp/ext-check >/dev/null && echo "$f OK"; done

# Zip exactly what CI ships (for the first manual dashboard upload)
build:
    cd extension && zip -r ../extension.zip .
    @echo "extension.zip ready"

# Deploying = tagging; CI publishes. Bump manifest version first.
deploy:
    #!/usr/bin/env bash
    set -euo pipefail
    v="$(jq -r .version extension/manifest.json)"
    git diff --quiet || { echo "commit first" >&2; exit 1; }
    git tag "v$v" && git push origin main "v$v"
    echo "tagged v$v — watch with: gh run watch"
