
#!/usr/bin/env bash
set -e

sudo tee /usr/local/bin/chrome-browser > /dev/null <<'EOF'
#!/bin/sh
exec /usr/bin/google-chrome \
  --no-sandbox \
  --disable-dev-shm-usage \
  "$@"
EOF

sudo chmod +x /usr/local/bin/chrome-browser

MENU="$HOME/.fluxbox/menu"

if [ -f "$MENU" ]; then
python3 - "$MENU" <<'PY'
from pathlib import Path
import sys

p = Path(sys.argv[1])
s = p.read_text()

items = """
[exec] (Google Chrome) { /usr/local/bin/chrome-browser } <>
[exec] (Visual Studio Code) { code --no-sandbox } <>
"""

if "Google Chrome" not in s:
    i = s.rfind("\n[end]")
    if i >= 0:
        s = s[:i] + "\n" + items + s[i:]
        p.write_text(s)
PY
fi

echo "Chrome and VS Code configured."
