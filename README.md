# CodexBD Termux Banner

![Platform](https://img.shields.io/badge/Platform-Termux%20(Android)-00FFFF?style=flat-square)
![Shell](https://img.shields.io/badge/Shell-Bash-03A9F4?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-00FF7F?style=flat-square)

All-in-one single-command custom ASCII & Braille banner tool for **Termux**. Copy each command one by one to create the banner, add your logo, set it permanently, or remove it anytime.

---

## Step 1: Create Banner Script (`~/banner.sh`)

Copy and paste this single command in Termux to create the banner script (replace `ইওর লোগো` with your own ASCII/Braille art if needed):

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
chmod +x ~/banner.sh
