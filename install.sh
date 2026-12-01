#!/bin/sh
set -eu
echo "=== OZY INTEL installer for iSH / Alpine ==="
if ! command -v apk >/dev/null 2>&1; then
  echo "ERROR: apk not found. This installer expects Alpine/iSH."
  exit 1
fi
echo "Checking Python 3..."
if ! command -v python3 >/dev/null 2>&1; then
  echo "Attempting to install python3 and ca-certificates..."
  apk add python3 ca-certificates
fi
BASE="${HOME}/ozy-intel"
mkdir -p "$BASE"/{data,reports,cases,logs}
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
cp "$SCRIPT_DIR/ozy_intel.py" "$BASE/ozy_intel.py"
cp "$SCRIPT_DIR/ozy" "$BASE/ozy"
chmod 700 "$BASE/ozy" "$BASE/ozy_intel.py"
if [ ! -f "$BASE/data/iocs.json" ]; then printf '[]\n' > "$BASE/data/iocs.json"; fi
cat > "$BASE/START-OZY.sh" <<'EOF'
#!/bin/sh
exec "$HOME/ozy-intel/ozy" "$@"
EOF
chmod 700 "$BASE/START-OZY.sh"
echo
echo "Installation complete: $BASE"
echo "Start interactive console: $BASE/START-OZY.sh"
echo "Start dashboard: $BASE/START-OZY.sh dashboard"
echo "Then open http://127.0.0.1:8765 in Safari on this iPad."
