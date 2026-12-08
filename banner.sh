#!/data/data/com.termux/files/usr/bin/bash

clear
SUBTITLE="${1:-CODEXBD // SYSTEM ONLINE}"

echo ""
printf "\033[1;36m"
cat << 'LOGO'
ইওর লোগো
LOGO
printf "\033[0m\n"
printf "\033[1;33m  %s\033[0m\n" "$SUBTITLE"
printf "\033[0;32m  ----------------------------------------\033[0m\n"
printf "\033[1;37m  User  : \033[0;36m%s\033[0m\n" "$(whoami)"
printf "\033[1;37m  Date  : \033[0;36m%s\033[0m\n" "$(date '+%a, %d %b %Y %I:%M %p')"
printf "\033[0;32m  ----------------------------------------\033[0m\n"
echo ""
