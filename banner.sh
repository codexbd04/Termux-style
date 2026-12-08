#!/data/data/com.termux/files/usr/bin/bash

clear
SUBTITLE="${1:-CODEX BD CYBER SECURITY // SYSTEM ONLINE}"
BANNER_PATH="$(realpath "$0" 2>/dev/null || echo "$HOME/banner.sh")"
MARKER_START="# >>> CODEXBD NETHUNTER BANNER & SHELL START <<<"
MARKER_END="# <<< CODEXBD NETHUNTER BANNER & SHELL END >>>"

# Colors
CYAN='\033[1;36m'
GREEN='\033[1;32m'
PURPLE='\033[1;35m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
BLUE='\033[1;34m'
WHITE='\033[1;37m'
GRAY='\033[0;90m'
NC='\033[0m'

# Permanent Delete Function (Removes both Banner & Custom NetHunter Shell)
delete_permanent() {
    if [ -f "$HOME/.bashrc" ]; then
        sed -i "/$MARKER_START/,/$MARKER_END/d" "$HOME/.bashrc"
        sed -i '/# CodexBD Custom Banner Auto-Start/d' "$HOME/.bashrc"
    fi
    unset PROMPT_COMMAND
    export PS1='\033[1;32m\u@\h\033[0m:\033[1;34m\w\033[0m\$ '
    printf "${GREEN}  [✓] Banner and custom shell prompt permanently removed!${NC}\n\n"
    cd "$HOME" || exit 0
    return 0
}

# Direct delete flag support
if [ "$1" = "--delete" ] || [ "$1" = "delete" ]; then
    printf "${YELLOW}  Do you want to permanently remove the banner and custom shell? (y/n): ${NC}"
    read -r del_choice
    case "$del_choice" in
        y|Y)
            delete_permanent
            exit 0
            ;;
        *)
            printf "${RED}  [!] Removal cancelled.${NC}\n\n"
            exit 0
            ;;
    esac
fi

# Banner Display
echo ""
printf "${CYAN}"
cat << 'LOGO'
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⣤⣤⣄⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⣶⣿⣿⣿⣿⣿⣿⣿⣿⣶⣤⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣤⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠿⠇⠸⠿⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⢿⠿⠛⣉⣡⣤⣶⣶⠶⠶⠶⣶⣦⣄⣉⠙⠻⡿⢿⣿⣿⣿⣿⣿⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⣿⣿⠿⠋⠁⣀⣤⡶⠛⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠛⠶⣤⣀⠈⠙⠻⣿⣿⣿⣇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⣿⠋⠁⣀⣴⠞⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠳⣦⣄⠀⠙⢿⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⠟⠁⣠⡾⠋⠀⠀⠀⠀⠀⠀⠀⣀⣀⣀⣠⣤⣤⣄⣀⣀⣀⠀⠀⠀⠀⠀⠀⠀⠙⢷⣄⠈⠻⣿⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⠏⢠⣾⠋⠀⠀⠀⠀⣠⣤⣶⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣦⣤⡀⠀⠀⠀⠀⠙⢷⣄⠹⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⠏⣰⠟⠁⠀⠀⠀⠀⢰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡀⠀⠀⠀⠀⠀⠻⣦⠙⣇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠏⣼⠃⠀⠀⡀⠀⠀⢀⡾⠟⠉⠉⠛⠻⠿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠟⠛⠉⠙⠻⣧⠀⠀⠀⢀⠀⠀⠘⢷⡘⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⠃⠀⠀⠈⠈⠆⠀⢸⣷⣶⠟⠃⠀⠀⠀⠀⠉⠙⣿⣟⠋⠉⠀⠀⠀⠀⠙⠻⣶⣿⡄⠀⠔⠁⡀⠀⠀⠘⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⠃⠀⠀⠀⠐⡠⠀⠀⢸⣿⣿⣶⣽⣦⣤⣿⣤⣤⠸⠿⠿⠄⣤⣤⣷⣤⣴⣧⣶⣿⣿⡇⠀⠀⡄⠀⠀⠀⠀⠘⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⠃⠀⠀⠀⠀⠀⠡⡀⠀⠸⣿⣿⣿⠿⠿⠛⠋⠉⠀⠀⠀⠀⠀⠀⠉⠛⠛⠿⢿⣿⣿⣿⠃⠀⢠⠃⠀⠀⠀⠀⠀⠘⣿⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⡏⠀⠀⠀⠀⠀⠀⠀⢅⡄⠀⠀⠀⠀⠀⠀⠀⢀⡀⣐⡐⢿⠿⣀⣂⢀⡀⠀⠀⠀⠀⠀⠀⠀⢰⡅⠀⠀⠀⠀⠀⠀⠀⢹⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⠀⠀⠀⠀⠀⠀⠀⠀⠈⠃⠀⠀⣀⡤⢰⡶⢍⣩⡌⢛⡉⣾⡿⢍⣛⢠⣭⡙⠶⠆⢤⣀⠀⠀⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⢿⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣏⠠⠺⠂⣶⢎⣩⡘⠿⠗⣴⣷⠚⠿⢢⣤⠰⢥⠈⠓⢠⣽⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠸⣷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢤⡄⠾⢃⣴⡜⢛⢱⣾⣆⢙⣍⣾⣿⡈⣛⢱⣶⡀⠂⢠⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢻⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠀⡄⠘⠃⢩⡸⣿⢇⣭⡄⢿⠿⣠⣧⡼⠿⢣⣤⠘⠋⢠⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢿⣄⠀⠀⠀⠀⢠⠊⠀⠀⡾⠀⠣⠐⠆⠛⢣⣶⡜⠻⠋⣶⣷⠙⡟⢱⣶⡎⣃⠰⠗⠘⠀⢱⠀⠀⠑⡄⠀⠀⠀⠀⣠⣿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢿⣇⠀⠀⠠⠏⠀⠀⠀⡇⡃⢠⠀⠀⠪⠃⣩⡹⣿⣇⣙⣍⢿⡿⢀⣥⡸⠟⠀⠀⠀⢠⢾⢠⠀⠀⠸⡄⠀⠀⣰⡿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡈⢿⡄⠀⠀⠀⠀⢸⠀⢡⠸⡄⢧⠀⠀⠀⠛⠃⣤⡄⠿⠿⢠⣶⠘⠛⠁⠀⠀⠀⣠⠇⡎⡸⠀⠀⠀⠀⠀⢠⡿⢁⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢿⡓⠀⠻⡆⠀⠀⠀⠸⠈⡄⢆⢡⡌⢳⡀⠀⢄⠀⠙⠁⣶⣷⠈⠋⠀⡀⠀⠀⠀⣴⢃⢘⠡⠇⠀⠀⠀⠀⢰⠟⠀⢞⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣤⡶⠀⠀⠀⠀⠙⢄⠀⠀⠀⢠⢹⡈⢄⠸⣦⢳⣄⠢⣑⢶⠄⣈⣀⠀⠖⢂⠀⠊⣠⣾⡁⣸⠆⣶⡰⠀⠀⠀⡠⠋⠀⠀⠀⠀⢶⣤⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⢀⣴⠟⠿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢧⠷⡀⠆⡻⠾⣹⣷⣌⠳⣕⣛⣂⣤⣶⡕⢀⣾⣿⠋⡶⠟⣀⣦⠃⠀⠀⠘⠀⠀⠀⠀⠀⠀⠀⣿⠿⣿⣦⣀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⣰⣿⡏⠀⠀⠘⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣾⢛⣄⠛⣨⠬⠼⢻⣷⣄⠙⠟⠻⠋⣤⣿⠏⣥⠞⢃⠄⣿⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠃⠀⠘⢹⣿⣆⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⢰⠟⠀⠁⠀⠀⠀⠑⠀⠀⠀⠀⠀⠀⠀⡆⠀⠀⠘⡜⢞⣽⠇⣉⠾⢚⣛⣸⠟⠁⠀⠀⠀⠙⣟⣴⠏⡅⣰⣾⡟⠀⠀⠀⢰⠀⠀⠀⠀⠀⠀⠀⠎⠀⠀⠀⠸⠁⢻⡆⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⠀⢹⡌⢿⣼⢋⣦⣿⡿⢛⣠⣤⣤⡶⣶⣤⡙⢫⣿⣥⣿⠏⡀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢹⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⠂⠘⣿⣆⠻⠛⠝⢁⣴⣿⣿⢋⡶⠟⣋⣿⢿⣦⡈⠋⠋⢼⠀⠐⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⠀⠀⠈⢯⠀⠀⢀⣿⡿⢩⡴⠾⣡⡾⣡⡶⢚⣿⡇⠀⠀⠀⠀⠀⠀⠀⢿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⠀⠀⠰⠀⢰⣴⣄⠻⣷⣟⣸⠟⣋⡥⠏⣼⣿⠏⣰⡷⠀⠈⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⠀⠀⠀⠰⠀⠹⣿⣧⡈⠻⣿⣾⢃⣶⣿⠟⢡⣾⠟⢀⠀⠀⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠀⠀⠀⠀⠀⠀⠐⠁⡈⢿⣿⣦⡈⠿⠾⠿⢁⣴⡿⠃⡆⠈⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠃⢠⠙⢿⣿⠀⠀⠀⡻⠋⠠⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢠⠀⠁⢴⣦⠂⠀⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠃⠈⡁⠘⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠰⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
LOGO
printf "${NC}\n"

printf "${YELLOW}  ⚡ %s${NC}\n" "$SUBTITLE"
printf "${GREEN}  ============================================================${NC}\n"
printf "${WHITE}  👑 Developer : ${GREEN}Khokon Talukdar${NC}\n"
printf "${WHITE}  🌐 Facebook  : ${CYAN}https://www.facebook.com/Khokon.talukder.2026${NC}\n"
printf "${WHITE}  🐙 GitHub    : ${GREEN}https://github.com/codexbd04${NC}\n"
printf "${WHITE}  ✈️  Telegram  : ${PURPLE}@d3v1lj0k3r${NC}\n"
printf "${GREEN}  ------------------------------------------------------------${NC}\n"
printf "${WHITE}  User         : ${CYAN}%s${NC}\n" "$(whoami)"
printf "${WHITE}  Date & Time  : ${CYAN}%s${NC}\n" "$(date '+%a, %d %b %Y | %I:%M %p')"
printf "${GREEN}  ============================================================${NC}\n"
echo ""

# When loaded automatically on shell startup, only show banner
if [ "$1" = "--startup" ]; then
    exit 0
fi

# Interactive Menu
printf "${CYAN}  [1] Set banner and shell with custom username${NC}\n"
printf "${RED}  [2] Permanently remove banner and custom shell${NC}\n"
printf "${GRAY}  [0] Exit${NC}\n"
printf "${YELLOW}  Choose an option (1/2/0): ${NC}"
read -r menu_opt

case "$menu_opt" in
    2)
        printf "${RED}  Are you sure you want to permanently remove the banner and custom shell? (y/n): ${NC}"
        read -r del_confirm
        case "$del_confirm" in
            y|Y)
                delete_permanent
                exit 0
                ;;
            *)
                printf "${YELLOW}  [!] Cancelled.${NC}\n\n"
                exit 0
                ;;
        esac
        ;;
    0)
        printf "${GRAY}  [!] Exiting...${NC}\n\n"
        exit 0
        ;;
    1|*)
        printf "${CYAN}  Enter your custom username (leave blank for 'user'): ${NC}"
        read -r custom_user
        [ -z "$custom_user" ] && custom_user="user"

        printf "${YELLOW}  Permanently save this banner and '%s@codexbd' shell? (y/n): ${NC}" "$custom_user"
        read -r save_confirm

        case "$save_confirm" in
            y|Y)
                touch "$HOME/.bashrc"
                sed -i "/$MARKER_START/,/$MARKER_END/d" "$HOME/.bashrc"
                sed -i '/# CodexBD Custom Banner Auto-Start/d' "$HOME/.bashrc"

                cat << EOF >> "$HOME/.bashrc"

$MARKER_START
if [ -f "$BANNER_PATH" ]; then
    bash "$BANNER_PATH" "$SUBTITLE" --startup
fi
export PS1="\[\033[1;34m\]┌──(\[\033[1;31m\]${custom_user}\[\033[1;32m\]㉿\[\033[1;36m\]codexbd\[\033[1;34m\])-[\[\033[1;33m\]\A\[\033[1;34m\]]-[\[\033[1;37m\]\w\[\033[1;34m\]]\n\[\033[1;34m\]└─\[\033[1;31m\]# \[\033[0m\]"
$MARKER_END
EOF

                printf "${GREEN}  [✓] Banner and '%s㉿codexbd' shell permanently saved! Redirecting to home...${NC}\n\n" "$custom_user"
                cd "$HOME" || exit 0
                ;;
            n|N)
                printf "${RED}  [!] Not saved. Exiting script...${NC}\n\n"
                exit 0
                ;;
            *)
                printf "${YELLOW}  [!] Invalid input! Please enter 'y' or 'n'.${NC}\n\n"
                exit 1
                ;;
        esac
        ;;
esac
