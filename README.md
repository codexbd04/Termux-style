# CodexBD Termux Banner

A Termux custom logo and Kali NetHunter-style shell prompt setup tool with interactive menu and permanent save/remove support.

## Install & Run

Copy and paste this single command in **Termux** to install dependencies, clone the repository, and open the setup menu:

```bash
pkg update -y && pkg upgrade -y && pkg install -y git bash figlet toilet ncurses-utils && rm -rf codexbd-termux-banner && git clone https://github.com/codexbd04/codexbd-termux-banner.git && cd codexbd-termux-banner && chmod +x install.sh banner.sh && bash install.sh
