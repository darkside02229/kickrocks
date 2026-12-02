#!/bin/sh
set -eu
echo "=== Kickrocks installer for iSH / Alpine ==="
if ! command -v apk >/dev/null 2>&1; then
  echo "ERROR: apk not found. This installer expects Alpine/iSH."
  exit 1
fi
echo "Checking Python 3..."
if ! command -v python3 >/dev/null 2>&1; then
  echo "Attempting to install python3 and ca-certificates..."
  apk add python3 ca-certificates
fi
BASE="${HOME}/kickrocks"
mkdir -p "$BASE/data" "$BASE/reports" "$BASE/cases" "$BASE/logs"
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
# Allow installation directly from ~/kickrocks as well as from a separate
# checkout or extracted archive. Avoid cp errors when source and destination
# are the same file.
if [ "$SCRIPT_DIR/kickrocks.py" != "$BASE/kickrocks.py" ]; then
  cp "$SCRIPT_DIR/kickrocks.py" "$BASE/kickrocks.py"
fi
if [ "$SCRIPT_DIR/kickrocks" != "$BASE/kickrocks" ]; then
  cp "$SCRIPT_DIR/kickrocks" "$BASE/kickrocks"
fi
chmod 700 "$BASE/kickrocks" "$BASE/kickrocks.py"
if [ ! -f "$BASE/data/iocs.json" ]; then printf '[]\n' > "$BASE/data/iocs.json"; fi
cat > "$BASE/START-KICKROCKS.sh" <<'EOF'
#!/bin/sh
exec "$HOME/kickrocks/kickrocks" "$@"
EOF
chmod 700 "$BASE/START-KICKROCKS.sh"
echo
echo "Installation complete: $BASE"
echo "Start interactive console: $BASE/START-KICKROCKS.sh"
echo "Start dashboard: $BASE/START-KICKROCKS.sh dashboard"
echo "Then open http://127.0.0.1:8765 in Safari on this iPad."
