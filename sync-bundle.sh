#!/bin/sh
# Refresh the copy of catalog.json that ships inside the app.
#
# The bundled copy is the last-resort fallback for first launch and offline use, so it is expected
# to lag behind what is published — this is not a sync that must be kept tight, just something
# worth running before a release.
set -eu

here=$(cd "$(dirname "$0")" && pwd)
source_file="$here/catalog.json"
destination="$here/../EpochKit/Sources/EpochKit/Resources/Catalog/catalog.json"

python3 -c "import json,sys; json.load(open(sys.argv[1]))" "$source_file"

mkdir -p "$(dirname "$destination")"
cp "$source_file" "$destination"
echo "Bundled fallback refreshed from $(python3 -c "import json,sys; print(json.load(open(sys.argv[1]))['version'])" "$source_file")"
