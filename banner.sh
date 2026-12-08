#!/data/data/com.termux/files/usr/bin/bash

SUBTITLE="${1:-CODEX BD CYBER SECURITY // SYSTEM ONLINE}"
BANNER_PATH="$HOME/banner.sh"
MARKER_START="# >>> CODEXBD NETHUNTER BANNER & SHELL START <<<"
MARKER_END="# <<< CODEXBD NETHUNTER BANNER & SHELL END >>>"

CYAN='\033[1;36m'
GREEN='\033[1;32m'
PURPLE='\033[1;35m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
WHITE='\033[1;37m'
GRAY='\033[0;90m'
NC='\033[0m'

print_logo_only() {
    clear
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
}

if [ "$1" = "--startup" ]; then
    print_logo_only
    exit 0
fi

delete_permanent() {
    if [ -f "$HOME/.bashrc" ]; then
        sed -i "/$MARKER_START/,/$MARKER_END/d" "$HOME/.bashrc"
        sed -i '/banner\.sh/d' "$HOME/.bashrc"
        sed -i '/CodexBD/d' "$HOME/.bashrc"
        sed -i '/codexbd/d' "$HOME/.bashrc"
        sed -i '/CYBER PORTAL/d' "$HOME/.bashrc"
    fi
    rm -f "$HOME/.hushlogin" "$HOME/banner.sh"
    unset PROMPT_COMMAND
    export PS1='\033[1;32m\u@\h\033[0m:\033[1;34m\w\033[0m\$ '
    printf "${GREEN}  [✓] Banner and custom shell permanently removed!${NC}\n\n"
    cd "$HOME" || exit 0
    exec bash
}

if [ "$1" = "--delete" ] || [ "$1" = "delete" ]; then
    print_logo_only
    printf "${YELLOW}  Permanently remove banner and custom shell? (y/n): ${NC}"
    read -r del_choice
    case "$del_choice" in
        y|Y)
            delete_permanent
            ;;
        *)
            printf "${RED}  [!] Removal cancelled.${NC}\n\n"
            exit 0
            ;;
    esac
fi

print_logo_only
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

printf "${CYAN}  [1] Set banner and custom NetHunter shell${NC}\n"
printf "${RED}  [2] Permanently remove banner and custom shell${NC}\n"
printf "${GRAY}  [0] Exit${NC}\n"
printf "${YELLOW}  Choose an option (1/2/0): ${NC}"
read -r menu_opt

case "$menu_opt" in
    2)
        printf "${RED}  Are you sure you want to permanently remove banner and custom shell? (y/n): ${NC}"
        read -r del_confirm
        case "$del_confirm" in
            y|Y)
                delete_permanent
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
    1)
        printf "${CYAN}  Enter your custom username (leave blank for 'user'): ${NC}"
        read -r custom_user
        [ -z "$custom_user" ] && custom_user="user"

        printf "${YELLOW}  Permanently save banner and '%s㉿codexbd' shell? (y/n): ${NC}" "$custom_user"
        read -r save_confirm

        case "$save_confirm" in
            y|Y)
                cp -f "$(realpath "$0" 2>/dev/null || echo "./banner.sh")" "$BANNER_PATH"
                chmod +x "$BANNER_PATH"
                touch "$HOME/.bashrc"

                sed -i "/$MARKER_START/,/$MARKER_END/d" "$HOME/.bashrc"
                sed -i '/banner\.sh/d' "$HOME/.bashrc"

                cat << EOF >> "$HOME/.bashrc"

$MARKER_START
if [ -f "$BANNER_PATH" ]; then
    bash "$BANNER_PATH" "$SUBTITLE" --startup
fi
export PS1="\[\033[1;34m\]┌──(\[\033[1;31m\]${custom_user}\[\033[1;32m\]㉿\[\033[1;36m\]codexbd\[\033[1;34m\])-[\[\033[1;33m\]\A\[\033[1;34m\]]-[\[\033[1;37m\]\w\[\033[1;34m\]]\n\[\033[1;34m\]└─\[\033[1;31m\]# \[\033[0m\]"
$MARKER_END
EOF

                cd "$HOME" || exit 0
                exec bash
                ;;
            n|N)
                printf "${RED}  [!] Not saved. Exiting...${NC}\n\n"
                exit 0
                ;;
            *)
                printf "${YELLOW}  [!] Invalid input! Use 'y' or 'n'.${NC}\n\n"
                exit 1
                ;;
        esac
        ;;
    *)
        printf "${YELLOW}  [!] Invalid option! Use 1, 2, or 0.${NC}\n\n"
        exit 1
        ;;
esac
