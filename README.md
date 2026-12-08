# CodexBD Termux Banner

Stylish custom Termux banner and live system info script for **Codex BD Cyber Security** by **Khokon Talukdar** (`@d3v1lj0k3r`).

---

## Description

**CodexBD Termux Banner** gives your Termux terminal a clean cyber-themed header, ASCII logo, developer profile details, and real-time device information — while keeping your existing custom shell prompt (`PS1`) completely intact.

---

## System Topics & Features

- **Cyber ASCII Banner:** Custom `CODEX BD` header & cyber frame (`banner.sh`)
- **Live System Info:** Displays Android device model, OS version, kernel, architecture, and current timestamp
- **Prompt Safe:** Does not overwrite or delete your existing custom Termux prompt
- **Single-Command Setup:** Installs all required packages (`git`, `bash`, `figlet`, `toilet`, `ncurses-utils`) and configures the banner in one go

---

## Required Packages

The single installation command automatically installs all required Termux packages:
- `git`
- `bash`
- `figlet`
- `toilet`
- `ncurses-utils`

---

## Quick Install (Single Command)

Copy and paste the following single command into **Termux** to install all dependencies, clone the repository, and run `install.sh`:

```bash
pkg update -y && pkg upgrade -y && pkg install git bash figlet toilet ncurses-utils -y && git clone https://github.com/codexbd04/codexbd-termux-banner.git && cd codexbd-termux-banner && chmod +x install.sh banner.sh && bash install.sh
```

---

## Manual Usage

If you already cloned the repository, run:

```bash
cd codexbd-termux-banner
chmod +x install.sh banner.sh
bash install.sh
```

To preview the banner anytime:

```bash
bash banner.sh
```

---

## Repository Structure

```text
codexbd-termux-banner/
├── banner.sh    # Main ASCII banner & system info script
├── install.sh   # Automated setup script for Termux
├── LICENSE      # License file
└── README.md    # Documentation
```

---

## Developer & Contact

- **Developer:** Khokon Talukdar
- **Brand:** Codex BD Cyber Security
- **Facebook:** https://www.facebook.com/Khokon.talukder.2026
- **GitHub:** https://github.com/codexbd04
- **Telegram:** `@d3v1lj0k3r`
