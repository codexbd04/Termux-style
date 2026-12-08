# CodexBD Termux Banner

A Termux multi-banner selector and Kali NetHunter-style custom shell prompt tool with interactive setup and permanent removal support.

## Install & Run

Copy and paste this single command in **Termux** to install dependencies, clone the repository, and launch the setup tool:

```bash
pkg update -y && pkg upgrade -y && pkg install -y git bash figlet toilet ncurses-utils && rm -rf codexbd-termux-banner && git clone https://github.com/codexbd04/codexbd-termux-banner.git && cd codexbd-termux-banner && chmod +x install.sh banner.sh && bash install.sh
