#!/data/data/com.termux/files/usr/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_BANNER="$SCRIPT_DIR/banner.sh"
DEST_BANNER="$HOME/banner.sh"
MARKER_START="# >>> CODEXBD NETHUNTER BANNER & SHELL START <<<"
MARKER_END="# <<< CODEXBD NETHUNTER BANNER & SHELL END >>>"

if [ ! -f "$SRC_BANNER" ]; then
    echo "[!] Error: banner.sh not found in $SCRIPT_DIR"
    exit 1
fi

chmod +x "$SRC_BANNER"

case "${1:-menu}" in
    remove|-r|--remove|uninstall|-u)
        if [ -f "$HOME/.bashrc" ]; then
            sed -i "/$MARKER_START/,/$MARKER_END/d" "$HOME/.bashrc"
            sed -i '/banner\.sh/d' "$HOME/.bashrc"
            sed -i '/CodexBD/d' "$HOME/.bashrc"
            sed -i '/codexbd/d' "$HOME/.bashrc"
            sed -i '/CYBER PORTAL/d' "$HOME/.bashrc"
        fi
        rm -f "$HOME/.hushlogin" "$DEST_BANNER"
        unset PROMPT_COMMAND
        export PS1='\033[1;32m\u@\h\033[0m:\033[1;34m\w\033[0m\$ '
        echo "[✓] Removed banner and custom shell cleanly."
        cd "$HOME" || exit 0
        exec bash
        ;;
    *)
        bash "$SRC_BANNER" "${2:-CODEX BD CYBER SECURITY // SYSTEM ONLINE}"
        ;;
esac
