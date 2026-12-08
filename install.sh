#!/data/data/com.termux/files/usr/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODE="${1:-run}"
SUBTITLE="${2:-CODEXBD // SYSTEM ONLINE}"
DEST_BANNER="$HOME/banner.sh"
MARKER_START="# >>> CODEXBD NETHUNTER BANNER & SHELL START <<<"
MARKER_END="# <<< CODEXBD NETHUNTER BANNER & SHELL END >>>"

if [ ! -f "$SCRIPT_DIR/banner.sh" ]; then
  echo "[!] Error: banner.sh not found in $SCRIPT_DIR"
  exit 1
fi

case "$MODE" in
  run|-r|--run)
    cp -f "$SCRIPT_DIR/banner.sh" "$DEST_BANNER"
    chmod +x "$DEST_BANNER"
    bash "$DEST_BANNER" "$SUBTITLE"
    ;;
  permanent|-p|--permanent)
    cp -f "$SCRIPT_DIR/banner.sh" "$DEST_BANNER"
    chmod +x "$DEST_BANNER"
    touch ~/.hushlogin
    bash "$DEST_BANNER" "$SUBTITLE"
    ;;
  remove|-u|--uninstall)
    if [ -f ~/.bashrc ]; then
      sed -i "/$MARKER_START/,/$MARKER_END/d" ~/.bashrc
      sed -i '/banner\.sh/d' ~/.bashrc
      sed -i '/# CodexBD Custom Banner Auto-Start/d' ~/.bashrc
    fi
    rm -f ~/.hushlogin
    unset PROMPT_COMMAND
    export PS1='\033[1;32m\u@\h\033[0m:\033[1;34m\w\033[0m\$ '
    echo "Banner and custom shell removed successfully!"
    cd "$HOME" || exit 0
    ;;
  *)
    echo "Usage: bash install.sh [run|permanent|remove] \"SUBTITLE\""
    ;;
esac
