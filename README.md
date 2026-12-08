# CodexBD Termux Banner

Stylish custom Termux banner and Kali NetHunter-style shell setup for **Codex BD Cyber Security** by **Khokon Talukdar** (`@d3v1lj0k3r`)[span_3](start_span)[span_3](end_span)[span_4](start_span)[span_4](end_span)[span_5](start_span)[span_5](end_span).

## One-Click Install & Run (Single Command)

Copy and paste this single command in **Termux** to update packages, install required dependencies, clone the repository, and launch the tool:

```bash
pkg update -y && pkg upgrade -y && pkg install git bash figlet toilet ncurses-utils -y && git clone [https://github.com/codexbd04/codexbd-termux-banner.git](https://github.com/codexbd04/codexbd-termux-banner.git) && cd codexbd-termux-banner && chmod +x install.sh banner.sh && bash install.sh
