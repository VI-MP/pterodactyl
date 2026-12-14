#!/bin/bash
# Checks the Pterodactyl files before they are published: all of them are there, the egg is a valid egg and the
# shell scripts parse. Usage: bash tools/check.sh <dir with the files>
set -euo pipefail
dir=${1:-.}
for f in Dockerfile README.md build-egg.py egg-vi-mp.json install-autoupdate.sh start.sh \
         vimp-autoupdate.service vimp-autoupdate.sh vimp-autoupdate.timer; do
    [ -s "$dir/$f" ] || { echo "check: $f is missing or empty"; exit 1; }
done
for f in install-autoupdate.sh start.sh vimp-autoupdate.sh; do
    bash -n "$dir/$f" || { echo "check: $f does not parse"; exit 1; }
done
python3 - "$dir/egg-vi-mp.json" << 'PY'
import json, sys
egg = json.load(open(sys.argv[1], encoding="utf-8"))
for key in ("name", "docker_images", "startup", "scripts", "variables"):
    if not egg.get(key):
        sys.exit(f"check: egg-vi-mp.json has no '{key}'")
print(f"check: ok: egg '{egg['name']}' with {len(egg['variables'])} variables")
PY
