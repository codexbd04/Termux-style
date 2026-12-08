#!/data/data/com.termux/files/usr/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODE="${1:-run}"
SUBTITLE="${2:-CODEXBD // SYSTEM ONLINE}"

case "$MODE" in
  run|-r|--run)
    cp "$SCRIPT_DIR/banner.sh" ~/banner.sh
    chmod +x ~/banner.sh
    bash ~/banner.sh "$SUBTITLE"
    ;;
  permanent|-p|--permanent)
    cp "$SCRIPT_DIR/banner.sh" ~/banner.sh
    chmod +x ~/banner.sh
    sed -i '/banner\.sh/d' ~/.bashrc
    touch ~/.hushlogin
    echo "bash ~/banner.sh \"$SUBTITLE\"" >> ~/.bashrc
    echo "Permanent banner set successfully!"
    ;;
  remove|-u|--uninstall)
    sed -i '/banner\.sh/d' ~/.bashrc
    rm -f ~/.hushlogin ~/banner.sh
    echo "Banner removed successfully!"
    ;;
  *)
    echo "Usage: bash install.sh [run|permanent|remove] \"SUBTITLE\""
    ;;
esac
