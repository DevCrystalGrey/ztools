```bash
#!/usr/bin/env bash
# install.sh — ztools installer
# Usage: sudo ./install.sh [uninstall|reinstall]

set -euo pipefail

LIB_DIR="/usr/local/lib"
BIN_DIR="/usr/local/bin"

LIB="libs/zques_lib.sh"
TOOLS=("tools/zques.sh" "tools/zmsgh.sh")
TOOL_NAMES=("zques" "zmsgh")

# ─── Root check ─────────────────────────────────────────────

if [[ $EUID -ne 0 ]]; then
    echo "Please run as root: sudo ./install.sh"
    exit 1
fi

# ─── Repository check ───────────────────────────────────────

if [[ ! -f "$LIB" ]]; then
    echo "Error: Run this script from the root of the ztools repo." >&2
    exit 1
fi

# ─── Uninstall ──────────────────────────────────────────────

uninstall_ztools() {
    echo "Uninstalling ztools..."

    rm -f "$LIB_DIR/zques_lib.sh"

    for name in "${TOOL_NAMES[@]}"; do
        rm -f "$BIN_DIR/$name"
    done

    echo "✔ ztools has been removed."
}

# ─── Install ────────────────────────────────────────────────

install_ztools() {
    echo "Checking dependencies..."

    if ! command -v zenity &>/dev/null; then
        echo "Warning: zenity is not installed."
        echo "Install zenity using your distribution's package manager."
        echo ""
    fi

    for src in "${TOOLS[@]}"; do
        if [[ ! -f "$src" ]]; then
            echo "Error: Missing tool: $src" >&2
            exit 1
        fi
    done

    mkdir -p "$LIB_DIR" "$BIN_DIR"

    echo "Installing library → $LIB_DIR/zques_lib.sh"
    command install -m 644 "$LIB" "$LIB_DIR/zques_lib.sh"

    for i in "${!TOOLS[@]}"; do
        src="${TOOLS[$i]}"
        name="${TOOL_NAMES[$i]}"

        echo "Installing tool → $BIN_DIR/$name"
        command install -m 755 "$src" "$BIN_DIR/$name"
    done

    echo ""
    echo "✔ ztools installed successfully!"
    echo ""
    echo "  zques  – show a dialog locally"
    echo "  zmsgh  – send a dialog to a friend over SSH"
    echo ""
    echo "To uninstall: sudo ./install.sh uninstall"
    echo "To reinstall: sudo ./install.sh reinstall"
}

# ─── Dispatch ───────────────────────────────────────────────

case "${1:-}" in
    uninstall)
        uninstall_ztools
        ;;
    reinstall)
        echo "Reinstalling ztools..."
        uninstall_ztools
        echo ""
        install_ztools
        ;;
    "")
        install_ztools
        ;;
    *)
        echo "Usage: sudo ./install.sh [uninstall|reinstall]" >&2
        exit 1
        ;;
esac
``````bash
#!/usr/bin/env bash
# install.sh — ztools installer
# Usage: sudo ./install.sh [uninstall|reinstall]

set -euo pipefail

LIB_DIR="/usr/local/lib"
BIN_DIR="/usr/local/bin"

LIB="libs/zques_lib.sh"
TOOLS=("tools/zques.sh" "tools/zmsgh.sh")
TOOL_NAMES=("zques" "zmsgh")

if [[ $EUID -ne 0 ]]; then
  echo "Please run as root: sudo ./install.sh"
  exit 1
fi

if [[ ! -f "$LIB" ]]; then
  echo "Error: Run this script from the root of the ztools repo." >&2
  exit 1
fi

uninstall() {
  echo "Uninstalling ztools..."

  rm -f "$LIB_DIR/zques_lib.sh"

  for name in "${TOOL_NAMES[@]}"; do
    rm -f "$BIN_DIR/$name"
  done

  echo "✔ ztools has been removed."
}

install() {
  echo "Checking dependencies..."

  if ! command -v zenity &>/dev/null; then
    echo "Warning: zenity is not installed."
    echo "Install it using your distribution's package manager."
    echo ""
  fi

  for src in "${TOOLS[@]}"; do
    if [[ ! -f "$src" ]]; then
      echo "Error: Missing tool: $src" >&2
      exit 1
    fi
  done

  mkdir -p "$LIB_DIR" "$BIN_DIR"

  echo "Installing library → $LIB_DIR/zques_lib.sh"
  install -m 644 "$LIB" "$LIB_DIR/zques_lib.sh"

  for i in "${!TOOLS[@]}"; do
    src="${TOOLS[$i]}"
    name="${TOOL_NAMES[$i]}"

    echo "Installing tool → $BIN_DIR/$name"
    install -m 755 "$src" "$BIN_DIR/$name"
  done

  echo ""
  echo "✔ ztools installed successfully!"
  echo ""
  echo "  zques  – show a dialog locally"
  echo "  zmsgh  – send a dialog to a friend over SSH"
  echo ""
  echo "To uninstall: sudo ./install.sh uninstall"
  echo "To reinstall: sudo ./install.sh reinstall"
}

case "${1:-}" in
  uninstall)
    uninstall
    ;;
  reinstall)
    echo "Reinstalling ztools..."
    uninstall
    echo ""
    install
    ;;
  "")
    install
    ;;
  *)
    echo "Usage: sudo ./install.sh [uninstall|reinstall]" >&2
    exit 1
    ;;
esac
```
