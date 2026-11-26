#!/usr/bin/env bash
# Builds visualization/Project_B_Visualization.zip from the files tracked in git:
# the dashboard code, the SQL it runs, a screenshot of every tab and a README.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
d="$tmp/Project_B_Visualization"
mkdir -p "$d/screenshots"
git archive HEAD app steamdb sql/queries.sql requirements.txt | tar -x -C "$d"
cp report/screenshots/tab*.png "$d/screenshots/"
# Same README, with the links pointing inside the zip.
python3 - "$d/README.md" <<'PY'
import re, sys
t = open("visualization/README.md", encoding="utf-8").read()
t = re.sub(r"\*\*Download everything in one file:\*\*.*?this guide\)\.\n\n", "", t, flags=re.S)
t = t.replace("[`report/screenshots/`](../report/screenshots/)", "[`screenshots/`](screenshots/)")
t = t.replace("../report/screenshots/", "screenshots/")
t = t.replace("[README](../README.md)", "[README](https://github.com/ofernandezr29/steam-db)")
t = t.replace("](../", "](")
t = t.replace("```bash\nscripts/setup.sh",
              "`scripts/setup.sh` is in the full repository:\n\n```bash\nscripts/setup.sh")
open(sys.argv[1], "w", encoding="utf-8").write(t)
PY
rm -f visualization/Project_B_Visualization.zip
(cd "$tmp" && zip -qr -X - Project_B_Visualization) > visualization/Project_B_Visualization.zip
echo "wrote visualization/Project_B_Visualization.zip"
