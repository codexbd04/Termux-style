# CodexBD Termux Banner

![Platform](https://img.shields.io/badge/Platform-Termux%20(Android)-00FFFF?style=flat-square)
![Shell](https://img.shields.io/badge/Shell-Bash-03A9F4?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-00FF7F?style=flat-square)

A clean, single-command custom ASCII & Braille banner tool for **Termux**. Every single command is separated into its own copy box so you can run them one by one.

---

## Step 1: Create Banner Script (`~/banner.sh`)

Copy and paste this command to create `~/banner.sh` (replace `ইওর লোগো` with your custom ASCII/Braille logo):

```bash
cat << 'EOF' > ~/banner.sh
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
EOF
