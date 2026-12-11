# CODEX BD Banner & Termux-style

All-in-one Termux customization script featuring **11 ASCII banners**, an independent `user㉿codexbd` shell prompt, **150 background color themes** (+ HEX), and **105 stylish fonts** (+ Local TTF).

**Developer:** Khokon Talukdar (`codexbd04`)  
**Contact:** https://www.facebook.com/Khokon.talukder.2026

---

## Menu Options
- **[1] Banner** --> 11 ASCII Banners (sets only banner)
- **[2] Shell Prompt** --> Custom `user㉿codexbd` (sets only shell prompt)
- **[3] Background Color** --> 150 Themes + HEX
- **[4] Font** --> 105 Fonts + Local TTF
- **[5] Remove All** --> Banner, Shell, Color & Font
- **[0] Exit** --> Close Menu

---

## One-Command Install & Run (Termux)

```bash
pkg update -y && pkg install -y curl ncurses-utils && mkdir -p ~/.termux ~/.termux/fonts && curl -fsSL https://raw.githubusercontent.com/codexbd04/Termux-style/main/banner.sh -o ~/banner.sh && chmod +x ~/banner.sh && bash ~/banner.sh
