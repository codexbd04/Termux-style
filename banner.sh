#!/data/data/com.termux/files/usr/bin/bash

SUBTITLE="CODEX BD CYBER SECURITY // SYSTEM ONLINE"
BANNER_PATH="$HOME/banner.sh"
ACTIVE_BANNER_FILE="$HOME/.codexbd_selected_banner"
BANNER_ENABLED_FILE="$HOME/.codexbd_banner_enabled"

MARKER_BANNER_START="# >>> CODEXBD BANNER ONLY START <<<"
MARKER_BANNER_END="# <<< CODEXBD BANNER ONLY END >>>"
MARKER_SHELL_START="# >>> CODEXBD SHELL ONLY START <<<"
MARKER_SHELL_END="# <<< CODEXBD SHELL ONLY END >>>"
LEGACY_MARKER_START="# >>> CODEXBD NETHUNTER BANNER & SHELL START <<<"
LEGACY_MARKER_END="# <<< CODEXBD NETHUNTER BANNER & SHELL END >>>"

COLORS_FILE="$HOME/.termux/colors.properties"
FONT_FILE="$HOME/.termux/font.ttf"
FONTS_DIR="$HOME/.termux/fonts"
mkdir -p "$HOME/.termux" "$FONTS_DIR"

CYAN='\033[1;36m'
GREEN='\033[1;32m'
PURPLE='\033[1;35m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
WHITE='\033[1;37m'
GRAY='\033[0;90m'
BLUE='\033[1;34m'
NC='\033[0m'

R="$RED"
G="$GREEN"
Y="$YELLOW"
B="$CYAN"
M="$PURPLE"
C="$CYAN"
W="$WHITE"
D="$GRAY"
RST="$NC"

# 150 Real, Rich & Vivid Colors: "Name|BG_HEX|FG_HEX|CUR_HEX"
THEMES=(
  "Pure Red|#FF0000|#FFFFFF|#FFFF00"
  "Vivid Crimson|#DC143C|#FFFFFF|#38BDF8"
  "Deep Scarlet|#B91C1C|#FEF2F2|#FACC15"
  "Dark Maroon|#7F1D1D|#FEE2E2|#FB923C"
  "Pure Green|#00FF00|#050505|#FF00FF"
  "Vivid Emerald|#059669|#ECFDF5|#FACC15"
  "Deep Forest|#064E3B|#D1FAE5|#34D399"
  "Dark Jungle|#022C22|#A7F3D0|#4ADE80"
  "Pure Blue|#0000FF|#FFFFFF|#00FFFF"
  "Royal Blue|#1D4ED8|#EFF6FF|#FACC15"
  "Cobalt Navy|#1E3A8A|#DBEAFE|#38BDF8"
  "Midnight Blue|#0F172A|#F8FAFC|#38BDF8"
  "Pure Yellow|#EAB308|#09090B|#DC2626"
  "Rich Gold|#D97706|#FFFBEB|#FFFFFF"
  "Deep Amber|#B45309|#FEF3C7|#38BDF8"
  "Burnt Orange|#EA580C|#FFF7ED|#FACC15"
  "Vivid Orange|#F97316|#09090B|#000000"
  "Pure Cyan|#06B6D4|#041318|#FACC15"
  "Deep Teal|#0F766E|#F0FDFA|#FACC15"
  "Dark Cyan|#164E63|#ECFEFF|#22D3EE"

  "Pure Magenta|#C026D3|#FDF4FF|#FACC15"
  "Vivid Purple|#7E22CE|#FAF5FF|#FACC15"
  "Deep Violet|#5B21B6|#F5F3FF|#38BDF8"
  "Dark Indigo|#312E81|#EEF2FF|#F472B6"
  "Hot Pink|#DB2777|#FDF2F8|#FACC15"
  "Deep Rose|#9D174D|#FCE7F3|#38BDF8"
  "Neon Lime|#65A30D|#090D04|#FF007F"
  "Electric Blue|#2563EB|#FFFFFF|#FACC15"
  "Cyber Neon Red|#FF1E56|#FFFFFF|#00F5D4"
  "Matrix Green|#00B843|#040D06|#FFFFFF"
  "Plasma Purple|#6D28D9|#FFFFFF|#22D3EE"
  "Laser Magenta|#D946EF|#09040C|#FACC15"
  "Tangerine Blaze|#EA580C|#FFFFFF|#00E5FF"
  "Turquoise Pulse|#0891B2|#FFFFFF|#FACC15"
  "Crimson Blood|#991B1B|#FFFFFF|#38BDF8"
  "Sapphire Bolt|#1E40AF|#FFFFFF|#FACC15"
  "Emerald Bolt|#047857|#FFFFFF|#FACC15"
  "Violet Storm|#4C1D95|#FFFFFF|#38BDF8"
  "Ruby Flame|#BE123C|#FFFFFF|#FACC15"
  "Aqua Surge|#0E7490|#FFFFFF|#FACC15"

  "Dark Espresso|#29170E|#FDECE2|#F59E0B"
  "Rich Chocolate|#3B1E12|#FFF7ED|#FACC15"
  "Dark Mahogany|#4A1510|#FEE2E2|#FBBF24"
  "Deep Burgundy|#581121|#FFE4E6|#38BDF8"
  "Wine Velvet|#4C0519|#FFE4E6|#FACC15"
  "Bronze Forge|#45270B|#FEF3C7|#38BDF8"
  "Rust Iron|#5C1D0C|#FFEDD5|#FACC15"
  "Olive Army|#365314|#ECFCCB|#FACC15"
  "Pine Wood|#14532D|#DCFCE7|#FACC15"
  "Slate Charcoal|#1E293B|#F8FAFC|#38BDF8"
  "Graphite Dark|#18181B|#FAFAFA|#F43F5E"
  "Jet Black|#000000|#FFFFFF|#00FF88"
  "Steel Navy|#172554|#EFF6FF|#38BDF8"
  "Plum Wine|#4A044E|#FAE8FF|#FACC15"
  "Cinnamon Dark|#431407|#FFEDD5|#38BDF8"
  "Copper Oxide|#134E4A|#CCFBF1|#FACC15"
  "Indigo Night|#1E1B4B|#E0E7FF|#F472B6"
  "Charcoal Crimson|#2A0A12|#FFE4E6|#FB7185"
  "Forest Moss|#1A2E05|#ECFCCB|#38BDF8"
  "Deep Ocean|#082F49|#E0F2FE|#FACC15"

  "Traffic Red|#E11D48|#FFFFFF|#FACC15"
  "Signal Orange|#EA580C|#09090B|#FFFFFF"
  "Goldenrod Rich|#CA8A04|#09090B|#FFFFFF"
  "Kelly Green|#16A34A|#050E08|#FFFFFF"
  "Cerulean Strong|#0284C7|#FFFFFF|#FACC15"
  "Ultramarine Deep|#3730A3|#FFFFFF|#FACC15"
  "Orchid Deep|#A21CAF|#FFFFFF|#FACC15"
  "Raspberry Bold|#BE185D|#FFFFFF|#FACC15"
  "Teal Strong|#0D9488|#041312|#FFFFFF"
  "Chartreuse Dark|#4D7C0F|#F7FEE7|#FACC15"
  "Amber Fire|#D97706|#090601|#FFFFFF"
  "Cobalt Strong|#1D4ED8|#FFFFFF|#FACC15"
  "Violet Royal|#6D28D9|#FFFFFF|#FACC15"
  "Fuchsia Deep|#C026D3|#FFFFFF|#FACC15"
  "Vermilion Rich|#DC2626|#FFFFFF|#FACC15"
  "Cyan Electric|#0891B2|#041217|#FFFFFF"
  "Jade Strong|#059669|#04140F|#FFFFFF"
  "Blueberry Dark|#1E3A8A|#FFFFFF|#FACC15"
  "Plum Bold|#701A75|#FFFFFF|#FACC15"
  "Saffron Deep|#B45309|#FFFFFF|#FACC15"

  "Crimson Fire|#B91C1C|#FFFFFF|#00FFFF"
  "Emerald Pulse|#10B981|#05140E|#FFFFFF"
  "Royal Sapphire|#2563EB|#FFFFFF|#FFEB3B"
  "Solar Yellow|#FACC15|#09090B|#DC2626"
  "Neon Coral|#FF4D6D|#090406|#00F5D4"
  "Deep Lagoon|#0369A1|#FFFFFF|#FACC15"
  "Purple Haze|#7E22CE|#FFFFFF|#00FF9C"
  "Dark Mint|#047857|#FFFFFF|#FACC15"
  "Firebrick|#B22222|#FFFFFF|#FACC15"
  "Dodger Blue|#1E90FF|#050A14|#FFFFFF"
  "Dark Orchid|#9932CC|#FFFFFF|#FACC15"
  "Dark Turquoise|#00CED1|#051214|#FF007F"
  "Dark Orange|#FF8C00|#0A0600|#000000"
  "Medium Violet Red|#C71585|#FFFFFF|#FACC15"
  "Sea Green|#2E8B57|#FFFFFF|#FACC15"
  "Steel Blue|#4682B4|#060D14|#FFFFFF"
  "Dark Magenta|#8B008B|#FFFFFF|#FACC15"
  "Dark Goldenrod|#B8860B|#FFFFFF|#000000"
  "Dark Slate Blue|#483D8B|#FFFFFF|#FACC15"
  "Dark Olive Green|#556B2F|#FFFFFF|#FACC15"

  "Racing Red|#E60026|#FFFFFF|#FACC15"
  "Ferrari Rosso|#D40000|#FFFFFF|#00FFFF"
  "Venom Green|#1DB954|#040D07|#FFFFFF"
  "Acid Lime|#84CC16|#080F02|#FF0055"
  "Hyper Cobalt|#0047AB|#FFFFFF|#FACC15"
  "Electric Cyan|#00B4D8|#031014|#FACC15"
  "Neon Grape|#9D4EDD|#FFFFFF|#FACC15"
  "Hot Magenta|#FF007F|#FFFFFF|#FACC15"
  "Blaze Coral|#FF3B30|#FFFFFF|#FACC15"
  "Sunset Copper|#C2410C|#FFF7ED|#FACC15"
  "Mustard Bold|#A16207|#FEFCE8|#FFFFFF"
  "Deep Clover|#15803D|#F0FDF4|#FACC15"
  "Tidal Blue|#0369A1|#F0F9FF|#FACC15"
  "Royal Violet|#5B21B6|#FFFFFF|#FACC15"
  "Berry Crush|#A21CAF|#FDF4FF|#FACC15"
  "Shocking Pink|#EC4899|#0D0409|#FACC15"
  "Deep Rust|#7C2D12|#FFF7ED|#FACC15"
  "Pine Emerald|#065F46|#ECFDF5|#FACC15"
  "Midnight Cobalt|#172554|#EFF6FF|#38BDF8"
  "Dark Mulberry|#500724|#FDF2F8|#FACC15"
  "Torch Orange|#EA580C|#FFFFFF|#00FFFF"
  "Emerald Shadow|#022C22|#ECFDF5|#34D399"
  "Imperial Purple|#4C1D95|#F5F3FF|#FACC15"
  "Cinnabar Red|#C81E1E|#FFFFFF|#FACC15"
  "Lagoon Teal|#0F766E|#FFFFFF|#FACC15"

  "Dark Bronze|#3F2A14|#FEF3C7|#F59E0B"
  "Oxblood Red|#4A0E17|#FFE4E6|#FACC15"
  "Deep Aubergine|#2E1065|#F3E8FF|#FACC15"
  "Dark Petrol|#0C4A6E|#E0F2FE|#38BDF8"
  "Forest Pine|#14532D|#F0FDF4|#4ADE80"
  "Dark Ochre|#713F12|#FEF9C3|#FACC15"
  "Crimson Shadow|#450A0A|#FEE2E2|#FB7185"
  "Indigo Abyss|#1E1B4B|#EEF2FF|#818CF8"
  "Teal Abyss|#042F2E|#CCFBF1|#2DD4BF"
  "Charcoal Iron|#1C1917|#FAFAF9|#F59E0B"
  "Dark Espresso Bean|#1E120B|#FDECE2|#FACC15"
  "Plum Shadow Deep|#3B0764|#FAF5FF|#F472B6"
  "Scarlet Rush|#DC2626|#FFFFFF|#00FFFF"
  "Blue Jay|#0284C7|#FFFFFF|#FACC15"
  "Jungle Emerald|#047857|#ECFDF5|#FACC15"
  "Amber Glow|#D97706|#09090B|#FFFFFF"
  "Rosewood Wine|#6B162A|#FFE4E6|#FACC15"
  "Cobalt Storm|#1E3A8A|#FFFFFF|#FACC15"
  "Grapevine|#581C87|#FAF5FF|#FACC15"
  "Copper Flame|#B45309|#FFFFFF|#00FFFF"
  "Emerald Night|#064E3B|#FFFFFF|#FACC15"
  "Ruby Night|#881337|#FFE4E6|#FACC15"
  "Sapphire Night|#172554|#FFFFFF|#FACC15"
  "Bronze Night|#451A03|#FEF3C7|#FACC15"
  "Obsidian Pure|#020202|#FFFFFF|#00E5FF"
)

# 105 Stylish Fonts: "Font Name|Google Fonts Raw TTF URL"
FONTS=(
  "JetBrains Mono|https://github.com/google/fonts/raw/main/ofl/jetbrainsmono/JetBrainsMono%5Bwght%5D.ttf"
  "Fira Code|https://github.com/google/fonts/raw/main/ofl/firacode/FiraCode%5Bwght%5D.ttf"
  "Space Mono|https://github.com/google/fonts/raw/main/ofl/spacemono/SpaceMono-Regular.ttf"
  "Ubuntu Mono|https://github.com/google/fonts/raw/main/ufl/ubuntumono/UbuntuMono-Regular.ttf"
  "Inconsolata|https://github.com/google/fonts/raw/main/ofl/inconsolata/Inconsolata%5Bwdth%2Cwght%5D.ttf"
  "Source Code Pro|https://github.com/google/fonts/raw/main/ofl/sourcecodepro/SourceCodePro%5Bwght%5D.ttf"
  "IBM Plex Mono|https://github.com/google/fonts/raw/main/ofl/ibmplexmono/IBMPlexMono-Regular.ttf"
  "Roboto Mono|https://github.com/google/fonts/raw/main/ofl/robotomono/RobotoMono%5Bwght%5D.ttf"
  "Cousine|https://github.com/google/fonts/raw/main/apache/cousine/Cousine-Regular.ttf"
  "Anonymous Pro|https://github.com/google/fonts/raw/main/ofl/anonymouspro/AnonymousPro-Regular.ttf"
  "PT Mono|https://github.com/google/fonts/raw/main/ofl/ptmono/PTMono-Regular.ttf"
  "Share Tech Mono|https://github.com/google/fonts/raw/main/ofl/sharetechmono/ShareTechMono-Regular.ttf"
  "VT323|https://github.com/google/fonts/raw/main/ofl/vt323/VT323-Regular.ttf"
  "Press Start 2P|https://github.com/google/fonts/raw/main/ofl/pressstart2p/PressStart2P-Regular.ttf"
  "Silkscreen|https://github.com/google/fonts/raw/main/ofl/silkscreen/Silkscreen-Regular.ttf"
  "Syne Mono|https://github.com/google/fonts/raw/main/ofl/synemono/SyneMono-Regular.ttf"
  "Major Mono Display|https://github.com/google/fonts/raw/main/ofl/majormonodisplay/MajorMonoDisplay-Regular.ttf"
  "Nova Mono|https://github.com/google/fonts/raw/main/ofl/novamono/NovaMono.ttf"
  "Overpass Mono|https://github.com/google/fonts/raw/main/ofl/overpassmono/OverpassMono%5Bwght%5D.ttf"
  "Red Hat Mono|https://github.com/google/fonts/raw/main/ofl/redhatmono/RedHatMono%5Bwght%5D.ttf"
  "Spline Sans Mono|https://github.com/google/fonts/raw/main/ofl/splinesansmono/SplineSansMono%5Bwght%5D.ttf"
  "Chivo Mono|https://github.com/google/fonts/raw/main/ofl/chivomono/ChivoMono%5Bwght%5D.ttf"
  "Azeret Mono|https://github.com/google/fonts/raw/main/ofl/azeretmono/AzeretMono%5Bwght%5D.ttf"
  "Martian Mono|https://github.com/google/fonts/raw/main/ofl/martianmono/MartianMono%5Bwdth%2Cwght%5D.ttf"
  "DM Mono|https://github.com/google/fonts/raw/main/ofl/dmmono/DMMono-Regular.ttf"
  "B612 Mono|https://github.com/google/fonts/raw/main/ofl/b612mono/B612Mono-Regular.ttf"
  "Lekton|https://github.com/google/fonts/raw/main/ofl/lekton/Lekton-Regular.ttf"
  "Cutive Mono|https://github.com/google/fonts/raw/main/ofl/cutivemono/CutiveMono-Regular.ttf"
  "Nanum Gothic Coding|https://github.com/google/fonts/raw/main/ofl/nanumgothiccoding/NanumGothicCoding-Regular.ttf"
  "Xanh Mono|https://github.com/google/fonts/raw/main/ofl/xanhmono/XanhMono-Regular.ttf"
  "Sono|https://github.com/google/fonts/raw/main/ofl/sono/Sono%5BMONO%2Cwght%5D.ttf"
  "Victor Mono|https://github.com/google/fonts/raw/main/ofl/victormono/VictorMono%5Bwght%5D.ttf"
  "Fira Mono|https://github.com/google/fonts/raw/main/ofl/firamono/FiraMono-Regular.ttf"
  "Fragment Mono|https://github.com/google/fonts/raw/main/ofl/fragmentmono/FragmentMono-Regular.ttf"
  "Noto Sans Mono|https://github.com/google/fonts/raw/main/ofl/notosansmono/NotoSansMono%5Bwdth%2Cwght%5D.ttf"
  "Geist Mono|https://github.com/google/fonts/raw/main/ofl/geistmono/GeistMono%5Bwght%5D.ttf"
  "Cascadia Code|https://github.com/google/fonts/raw/main/ofl/cascadiacode/CascadiaCode%5Bwght%5D.ttf"
  "Cascadia Mono|https://github.com/google/fonts/raw/main/ofl/cascadiamono/CascadiaMono%5Bwght%5D.ttf"
  "Spline Sans|https://github.com/google/fonts/raw/main/ofl/splinesans/SplineSans%5Bwght%5D.ttf"
  "Orbitron|https://github.com/google/fonts/raw/main/ofl/orbitron/Orbitron%5Bwght%5D.ttf"
  "Audiowide|https://github.com/google/fonts/raw/main/ofl/audiowide/Audiowide-Regular.ttf"
  "Rajdhani|https://github.com/google/fonts/raw/main/ofl/rajdhani/Rajdhani-Regular.ttf"
  "Chakra Petch|https://github.com/google/fonts/raw/main/ofl/chakrapetch/ChakraPetch-Regular.ttf"
  "Exo 2|https://github.com/google/fonts/raw/main/ofl/exo2/Exo2%5Bwght%5D.ttf"
  "Teko|https://github.com/google/fonts/raw/main/ofl/teko/Teko%5Bwght%5D.ttf"
  "Michroma|https://github.com/google/fonts/raw/main/ofl/michroma/Michroma-Regular.ttf"
  "Russo One|https://github.com/google/fonts/raw/main/ofl/russoone/RussoOne-Regular.ttf"
  "Syncopate|https://github.com/google/fonts/raw/main/ofl/syncopate/Syncopate-Regular.ttf"
  "Aldrich|https://github.com/google/fonts/raw/main/ofl/aldrich/Aldrich-Regular.ttf"
  "Electrolize|https://github.com/google/fonts/raw/main/ofl/electrolize/Electrolize-Regular.ttf"
  "Jura|https://github.com/google/fonts/raw/main/ofl/jura/Jura%5Bwght%5D.ttf"
  "Quantico|https://github.com/google/fonts/raw/main/ofl/quantico/Quantico-Regular.ttf"
  "Black Ops One|https://github.com/google/fonts/raw/main/ofl/blackopsone/BlackOpsOne-Regular.ttf"
  "Bungee|https://github.com/google/fonts/raw/main/ofl/bungee/Bungee-Regular.ttf"
  "Bungee Hairline|https://github.com/google/fonts/raw/main/ofl/bungeehairline/BungeeHairline-Regular.ttf"
  "Monoton|https://github.com/google/fonts/raw/main/ofl/monoton/Monoton-Regular.ttf"
  "Rubik Glitch|https://github.com/google/fonts/raw/main/ofl/rubikglitch/RubikGlitch-Regular.ttf"
  "Rubik Maze|https://github.com/google/fonts/raw/main/ofl/rubikmaze/RubikMaze-Regular.ttf"
  "Rubik Pixels|https://github.com/google/fonts/raw/main/ofl/rubikpixels/RubikPixels-Regular.ttf"
  "Rubik Vinyl|https://github.com/google/fonts/raw/main/ofl/rubikvinyl/RubikVinyl-Regular.ttf"
  "Nabla|https://github.com/google/fonts/raw/main/ofl/nabla/Nabla%5BEDPT%2CEHLT%5D.ttf"
  "Silkscreen Bold|https://github.com/google/fonts/raw/main/ofl/silkscreen/Silkscreen-Bold.ttf"
  "Pixelify Sans|https://github.com/google/fonts/raw/main/ofl/pixelifysans/PixelifySans%5Bwght%5D.ttf"
  "Workbench|https://github.com/google/fonts/raw/main/ofl/workbench/Workbench%5BBLED%2CSCAN%5D.ttf"
  "Syne|https://github.com/google/fonts/raw/main/ofl/syne/Syne%5Bwght%5D.ttf"
  "Space Grotesk|https://github.com/google/fonts/raw/main/ofl/spacegrotesk/SpaceGrotesk%5Bwght%5D.ttf"
  "JetBrains Mono Bold|https://github.com/google/fonts/raw/main/ofl/jetbrainsmono/JetBrainsMono-Bold.ttf"
  "Fira Code Bold|https://github.com/google/fonts/raw/main/ofl/firacode/FiraCode-Bold.ttf"
  "Space Mono Bold|https://github.com/google/fonts/raw/main/ofl/spacemono/SpaceMono-Bold.ttf"
  "Ubuntu Mono Bold|https://github.com/google/fonts/raw/main/ufl/ubuntumono/UbuntuMono-Bold.ttf"
  "Roboto Mono Bold|https://github.com/google/fonts/raw/main/ofl/robotomono/RobotoMono-Bold.ttf"
  "Source Code Pro Bold|https://github.com/google/fonts/raw/main/ofl/sourcecodepro/SourceCodePro-Bold.ttf"
  "IBM Plex Mono Bold|https://github.com/google/fonts/raw/main/ofl/ibmplexmono/IBMPlexMono-Bold.ttf"
  "Inconsolata Bold|https://github.com/google/fonts/raw/main/ofl/inconsolata/Inconsolata-Bold.ttf"
  "Orbitron Bold|https://github.com/google/fonts/raw/main/ofl/orbitron/Orbitron-Bold.ttf"
  "Rajdhani Bold|https://github.com/google/fonts/raw/main/ofl/rajdhani/Rajdhani-Bold.ttf"
  "Chakra Petch Bold|https://github.com/google/fonts/raw/main/ofl/chakrapetch/ChakraPetch-Bold.ttf"
  "Exo 2 Bold|https://github.com/google/fonts/raw/main/ofl/exo2/Exo2-Bold.ttf"
  "Space Grotesk Bold|https://github.com/google/fonts/raw/main/ofl/spacegrotesk/SpaceGrotesk-Bold.ttf"
  "Syne Bold|https://github.com/google/fonts/raw/main/ofl/syne/Syne-Bold.ttf"
  "Audiowide Regular|https://github.com/google/fonts/raw/main/ofl/audiowide/Audiowide-Regular.ttf"
  "Michroma Regular|https://github.com/google/fonts/raw/main/ofl/michroma/Michroma-Regular.ttf"
  "Jura Bold|https://github.com/google/fonts/raw/main/ofl/jura/Jura-Bold.ttf"
  "Quantico Bold|https://github.com/google/fonts/raw/main/ofl/quantico/Quantico-Bold.ttf"
  "Teko Bold|https://github.com/google/fonts/raw/main/ofl/teko/Teko-Bold.ttf"
  "Russo One Regular|https://github.com/google/fonts/raw/main/ofl/russoone/RussoOne-Regular.ttf"
  "Aldrich Regular|https://github.com/google/fonts/raw/main/ofl/aldrich/Aldrich-Regular.ttf"
  "Electrolize Regular|https://github.com/google/fonts/raw/main/ofl/electrolize/Electrolize-Regular.ttf"
  "B612 Mono Bold|https://github.com/google/fonts/raw/main/ofl/b612mono/B612Mono-Bold.ttf"
  "DM Mono Medium|https://github.com/google/fonts/raw/main/ofl/dmmono/DMMono-Medium.ttf"
  "Overpass Mono Bold|https://github.com/google/fonts/raw/main/ofl/overpassmono/OverpassMono-Bold.ttf"
  "Red Hat Mono Bold|https://github.com/google/fonts/raw/main/ofl/redhatmono/RedHatMono-Bold.ttf"
  "Chivo Mono Bold|https://github.com/google/fonts/raw/main/ofl/chivomono/ChivoMono-Bold.ttf"
  "Azeret Mono Bold|https://github.com/google/fonts/raw/main/ofl/azeretmono/AzeretMono-Bold.ttf"
  "Martian Mono Bold|https://github.com/google/fonts/raw/main/ofl/martianmono/MartianMono-Bold.ttf"
  "Lekton Bold|https://github.com/google/fonts/raw/main/ofl/lekton/Lekton-Bold.ttf"
  "Cutive Mono Regular|https://github.com/google/fonts/raw/main/ofl/cutivemono/CutiveMono-Regular.ttf"
  "Fragment Mono Regular|https://github.com/google/fonts/raw/main/ofl/fragmentmono/FragmentMono-Regular.ttf"
  "Victor Mono Bold|https://github.com/google/fonts/raw/main/ofl/victormono/VictorMono-Bold.ttf"
  "Geist Mono Bold|https://github.com/google/fonts/raw/main/ofl/geistmono/GeistMono-Bold.ttf"
  "Cascadia Code Bold|https://github.com/google/fonts/raw/main/ofl/cascadiacode/CascadiaCode-Bold.ttf"
  "Cascadia Mono Bold|https://github.com/google/fonts/raw/main/ofl/cascadiamono/CascadiaMono-Bold.ttf"
  "Pixelify Sans Bold|https://github.com/google/fonts/raw/main/ofl/pixelifysans/PixelifySans-Bold.ttf"
  "Spline Sans Mono Bold|https://github.com/google/fonts/raw/main/ofl/splinesansmono/SplineSansMono-Bold.ttf"
  "Space Mono Italic|https://github.com/google/fonts/raw/main/ofl/spacemono/SpaceMono-Italic.ttf"
)

print_banner_by_id() {
    local banner_id="${1:-1}"
    clear
    echo ""
    printf "${CYAN}"
    case "$banner_id" in
        1)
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
            ;;
        2)
            cat << 'LOGO'
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡄⠀⠀⠀⠀⠀⠀⠀⠀⢠⡆⠀⠀⠀⠀⠀⢀⣤⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣷⠀⠀⠀⠀⠀⠀⠀⢀⣿⣿⠀⠀⠀⢀⣴⣿⣿⠃⠀⠀⠀⠀⠀⠀⠀⠀⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣇⠀⠀⠀⠀⠀⠀⢸⣿⣿⠀⠀⢀⣾⣿⣿⣿⠀⠀⠀⠀⠀⠀⢀⣴⣾⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣿⣷⣄⡀⠀⠀⠀⣿⣿⣿⠀⠀⣼⣿⣿⣿⣿⠀⠀⠀⢀⣠⣶⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠀⠀⠀⠀⠀⠀⠀⠀⠸⣿⣿⣿⣿⣶⣄⣸⣿⣿⣿⣇⢰⣿⣿⣿⣿⣿⣆⣠⣴⣿⣿⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢹⣷⣦⣤⣤⣄⣀⣀⣀⣀⣹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⣤⣄⣀⣀⣀⣤⣤⣶⡶⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⣀⣀⣀⣀⣀⣴⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣦⣤⣤⣶⣶⠖⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠻⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣭⣤⣤⣤⣤⣤⠤⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⣹⣿⣿⣿⣿⣯⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⣿⣿⠿⠛⠁⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣾⣿⣿⣿⣿⣿⣿⣿⣷⡽⣿⣿⠿⠿⠿⠿⠿⠿⠇⠿⠿⠿⠿⣿⣿⣿⣿⡿⣛⣿⣿⣿⣿⣿⣿⣿⣷⠿⠛⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠛⠋⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⠻⠿⣿⣿⣿⣿⣿⣿⣿⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⢀⣀⣴⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⣿⣿⣿⣿⣿⣿⣿⣷⣶⣤⣀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠤⠴⠾⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠛⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣴⣿⡿⣿⣿⣿⣿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⣿⣿⣿⡿⠛⠉⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣀⣴⡾⠿⣛⣳⣿⣿⣿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⣿⣿⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠙⠛⠛⠛⢻⣿⣿⣿⡿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢿⣿⣿⣶⣤⡀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⣷⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣯⣭⣥⣤⣤⡀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⢿⣿⣿⣿⣷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣿⣋⠉⠉⠉⠉⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠜⠓⠉⢉⣿⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣤⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⡸⣿⣿⣿⣿⣶⣄⣀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⠛⠉⠉⠉⢀⣀⡀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣤⣤⡀⠀⠀⢠⡆⣿⣿⣿⣷⣄⣀⣤⣴⣶⣶⣶⣶⣶⣤⣀⠀⠀⠀⠀⠀⠠⢋⢺⣿⣆⠉⠉⠉⠉⠉⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡞⡻⣿⠀⠀⠀⠀⣀⣤⣶⣾⣿⣿⣿⣿⡗⠁⠀⢘⣛⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣄⡀⠀⣾⣄⣳⢿⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣾⢠⠱⣼⣧⣶⣶⣾⣿⣿⣿⣿⣿⣿⣿⣟⠀⢀⡠⣴⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡏⢃⡿⣻⣿⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠹⣿⣷⡿⣷⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡧⢸⡇⣿⡿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢿⣿⢿⡜⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⢸⣷⣿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢻⣾⡇⢹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠿⠿⠿⠿⠿⠿⢿⠿⠿⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⠿⠛⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠿⠈⣿⣿⣿⣿⣿⣟⣛⠛⠉⠡⠶⣶⣿⣿⣿⣿⣿⣿⣿⣿⠷⠺⠇⠀⠈⣩⣬⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠹⣿⣿⣿⣿⣿⣿⣷⣶⡦⣭⣭⣭⣭⣭⣭⣭⣭⣭⣭⣥⣤⣶⣶⣿⣿⣿⣿⣿⣿⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢿⣿⣿⣿⣿⣻⣿⣿⣮⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣆⠈⠻⢟⣛⣥⠘⣿⣿⣿⡏⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⡁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣻⣿⡿⣿⣿⡧⣿⣿⣿⡇⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⢛⡥⣺⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢃⣿⣿⣽⣟⠉⠀⣿⣿⣿⡇⠈⠉⠉⠉⠁⠀⠀⠀⠈⠉⠉⠉⠉⠀⠉⢶⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⣿⡟⠀⠀⣻⣿⣿⣇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⣿⣿⣿⡿⠁⠀⠀⣿⣿⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠰⣿⣿⣿⣿⣤⡀⠀⢀⣿⣿⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠸⣿⣿⣿⣿⣷⠀⠸⣿⣿⣿⣿⠀⠀⠀⠀⠀⢀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢻⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⠀⠀⣀⣤⣾⣿⣿⣦⣀⠀⣠⣶⣤⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣿⣿⣿⣿⡆⠻⣿⣿⡿⢟⡠⣾⣿⣿⣿⣿⣿⣿⣿⣷⣦⣍⢻⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢻⣿⣿⣿⣷⡀⢍⣩⣶⣿⣿⣿⣿⣿⡿⠻⠿⠿⣿⣿⣿⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣿⡛⣋⣵⣿⣿⣿⣿⡿⣿⡿⠋⠀⠀⡀⢠⣿⣿⣏⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣟⠿⢿⣿⣿⣷⣇⣀⣠⣤⣶⣶⣶⣾⣷⣶⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⡿⣟⣭⣾⣿⣿⣿⣿⣿⣿⡿⠟⢫⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⢿⣿⣿⣿⣿⣿⣶⣶⣮⢩⣶⣿⣭⡆⠻⣿⣿⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣼⣿⣿⣿⣿⣿⣿⣿⠇⣼⡀⣿⡟⣵⣿⣿⣿⠟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣯⡉⣾⣿⣿⡿⣼⣿⡿⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⣍⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢉⣽⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣟⢿⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⢻⣿⣿⣿⣿⣿⣿⣿⣿⡌⣿⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣤⣿⣿⣿⣿⣿⣿⣿⡟⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠙⠛⠿⢿⣿⣿⣿⣿⣿⣿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠉⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
LOGO
            ;;
        3)
            cat << 'LOGO'
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡄⠀⠀⠀⠀⠀⠀⠀⣠⣴⡟⠁⠀⠀⠀⠀⠀⠀⠀⢀⣀⡤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣾⠃⠀⠀⠀⠀⣀⣴⣿⣿⡟⠀⠀⠀⢀⣀⣤⣴⣶⣿⡿⠋⠀⠀⠀⠀⠀⢀⣀⣠⡤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⠀⠀⢀⣠⣾⣿⣿⣿⣿⣁⣤⣶⣾⣿⣿⣿⣿⣿⠋⠀⠀⣀⣠⣤⣶⣿⣿⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⠀⠀⠀⠀⢀⣼⣿⣿⡿⢀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣟⣥⣴⣾⣿⣿⣿⣿⣿⣿⠟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⡇⠀⠀⢀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣥⣤⣤⣤⣤⣤⣤⣤⣤⣤⣤⠤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⣿⣷⠀⢠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣿⣷⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠛⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⣄⡀⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠘⢿⣷⣶⣼⣿⣿⣿⣿⣿⣿⣿⣿⡿⠿⠗⠙⠻⣿⣿⣿⣿⡟⢿⣿⣿⣿⣿⣿⡎⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠈⢿⣿⣿⣿⣿⣿⡿⠟⠛⠉⠀⢀⣀⣤⠤⡀⠈⠻⣿⣿⣿⣄⠙⢿⣿⣿⣿⣿⡄⠙⠿⣿⣿⣿⣿⣿⣿⢻⣿⣿⣿⣿⣿⣿⣿⣿⣍⠉⠉⠛⠛⠿⠿⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠻⣿⡿⠟⠁⢀⣠⣤⣶⣿⣿⣿⣿⣶⡇⠀⠀⠈⠛⢿⣿⣆⠀⠉⠻⣿⣿⣿⡄⠀⠈⠙⠿⣿⣿⣿⡏⠻⣿⣿⣿⣿⣿⣿⣿⣿⣦⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠉⢀⣤⣶⣿⣿⣿⣿⣿⠿⠿⠟⣟⣁⠀⠀⠀⠀⠀⠙⠿⣆⠀⠀⠀⠙⢿⣿⡄⠀⠀⠀⠈⠙⠿⣿⡀⠈⠻⣿⣿⣿⣿⠿⣿⣿⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⣴⣿⣿⡟⠻⠟⢋⣁⣤⣶⣾⣿⣿⣿⡆⠀⠀⠀⠀⠀⠀⠈⠣⠀⠀⠀⠀⠈⠻⠄⠀⠀⠀⠀⠀⠈⠑⠀⠀⠈⠻⣿⣿⣇⠀⠉⠛⢷⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⢸⠛⡧⡘⠁⢰⣾⣿⣿⣿⣿⣿⣿⣿⡤⠧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣀⠀⠀⣀⡤⠤⠀⠀⠀⠀⠀⠀⠈⠻⣿⡀⠀⠀⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠸⠀⣢⣀⣿⣾⣿⣿⣿⣿⠿⠛⠉⠁⠀⠀⠀⠀⢀⣀⣤⣤⣶⣶⡞⣿⣿⣿⣿⣿⢇⣮⡞⡁⠀⣦⣤⠀⠙⣿⣶⣶⣄⠀⠘⢧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⣆⣿⣿⣿⣿⠿⠛⠉⠀⠀⠀⠀⠀⣠⡴⢶⣿⣿⣿⣿⣿⣿⣿⣿⡜⣿⣿⣿⣿⢸⣿⠁⠉⠀⠻⣿⡆⠀⢸⣿⣿⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⡿⡿⠃⠁⠀⠀⣀⠀⠀⢀⡬⠒⠚⠙⢻⣿⣿⣿⣿⣿⣿⣿⣷⢹⣿⣿⡏⣾⣿⣆⡐⠀⣶⢸⡷⠰⢸⣿⣿⣿⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠻⠋⠈⠀⠀⣠⣴⠋⣠⠞⡜⠁⡀⣴⢰⠁⣼⣿⣿⣿⣿⣿⣿⣿⣿⡇⢡⣻⡇⣿⣿⣿⢇⠀⢏⣾⠣⢀⣼⣿⣿⣿⣿⣿⣆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠈⠀⠀⠴⣿⣿⣿⣹⣿⣼⠃⠰⠛⠘⢈⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣾⣧⠁⣿⣿⣿⣧⣶⣾⠗⠄⣼⣿⣿⣿⣿⣿⡏⠻⣆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠡⠝⣿⣿⠋⠉⣻⣦⣤⣴⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣿⣿⣿⣿⣿⣿⠆⢠⣿⣿⣿⣿⣿⣿⣿⡀⠈⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠄⢸⣿⠓⠒⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡏⠉⠉⠁⢀⡜⣿⣿⣿⣿⣿⣿⣿⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣼⣿⠦⠐⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⢀⠀⣿⣼⣿⣹⣿⣿⣿⣿⣿⡈⠻⣇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⣿⣄⣠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠁⣀⣇⣿⣿⣇⣿⣿⣿⣿⣿⡇⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠠⠊⣿⣿⣿⣿⡼⡿⣿⠿⠟⠛⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⢿⣿⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢁⠔⢠⣿⠿⠛⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠰⢹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠃⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⠿⢟⣻⣭⣭⣭⣽⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠟⠛⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠿⣛⣫⡉⠉⣿⣿⣿⣿⣿⡿⠟⠋⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢻⣿⣧⣼⣿⠿⠛⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠿⠛⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
LOGO
            ;;
        4)
            cat << 'LOGO'
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⣿⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⣿⣿⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⡿⣿⡿⣿⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠀⠀⠀⠀⠀⠀⠀⣠⣿⣿⣿⣿⠇⣿⣇⠹⣿⣷⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⣧⠀⠀⠀⠀⢀⣴⣿⣿⣿⢃⣿⡀⣿⣿⡀⣝⣿⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣾⣿⣿⣇⠀⠀⣴⣿⣿⣿⣿⡏⡸⣿⡇⣿⣿⣇⣿⣿⣿⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⡇⢻⣿⣦⣾⣿⣿⣿⣿⡿⢸⣷⢹⠀⢧⣿⣿⢸⣿⣿⣿⣷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⣿⡇⠘⢿⣿⣿⣿⣿⣿⣿⢁⣿⣿⣧⠀⢸⣿⣿⣿⣿⣿⣿⣿⡆⠀⣼⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣼⣿⢸⡇⠀⠀⣿⣿⣿⢫⣿⠇⣼⡿⣿⠿⠆⢸⣿⣿⣿⣿⣿⣿⣿⡇⣼⣿⣷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣄⡀⠀⠀⡀⣸⣿⡝⠘⡇⠀⡀⡜⡿⢡⣿⡏⣰⣿⡇⢻⠀⠉⡜⣿⣿⢏⣀⣿⣿⣿⣿⣿⣿⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣻⣶⣄⡇⣿⢻⣿⡄⠃⠀⣧⠸⡄⣿⡟⢰⠏⣿⠀⢸⠀⠀⢸⠛⣡⠏⢹⡿⣻⣿⣿⣿⡿⠁⣇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢻⣷⠹⠿⠀⣿⠸⣿⣿⡀⠀⣿⡆⢳⡘⢠⡟⢰⡇⠀⠈⠀⠀⣿⢪⠏⠀⠈⣴⣿⣿⣿⠟⠀⠀⣿⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡀⢸⣿⣧⠀⠀⠸⡄⠻⣿⡇⠀⢻⣿⠈⣷⡸⡇⢸⠀⠀⠀⣠⡞⣱⠏⠀⠐⣼⡿⢛⡵⠋⠀⠀⠀⣹⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⣿⣿⣿⠀⠀⠀⠁⠀⠙⢿⠀⠀⠻⣇⠸⡇⠀⠘⠀⠀⡼⢋⣼⠏⠀⠀⠀⠁⠐⠋⠀⠀⠀⠀⢠⠿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⣿⠀⠀⢷⠀⠀⠀⠀⠀⠀⠀⠹⡄⠃⠀⠀⠀⠈⠁⠊⠌⡼⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⠄⠀⠈⠀⠀⠈⠃⠢⠀⠀⠀⡄⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⠃⠀⠀⢀⠔⠁⠀⣀⠆⠀⡀⢀⣀⣠⣴⡶⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣀⠀⠘⣄⠠⡐⢤⠈⢂⠀⠱⡄⠳⣼⣌⡄⠀⡀⠀⠀⠀⠀⠀⣰⡏⢀⠂⡰⠋⣠⣴⡿⢃⣴⠋⠀⠉⣻⠟⠙⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢻⣭⡉⠀⠈⢦⡀⢄⠱⣄⠢⠀⠀⠀⠉⠻⣾⡄⠱⠀⠀⠀⠀⣰⡟⡡⠋⠀⠀⠀⠙⢋⣴⠟⠁⠀⡠⠊⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⡻⣶⠀⠀⠙⢦⣣⡈⠀⠀⠀⠀⠀⠀⠈⢻⡄⠃⠀⢀⢰⠟⠐⠁⠀⠀⠀⠀⠀⠈⣡⣶⡴⠊⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢦⡑⢦⡀⠀⠙⢿⠀⠀⠀⠀⠀⠀⠀⠀⠙⡜⠠⢢⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⡋⠄⠀⢀⠠⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠳⣄⡙⠳⢀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⡉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠿⠦⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⠀⢠⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠀⠀⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⣠⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⡜⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠒⠀⢸⡦⠘⡄⠐⢦⣄⡀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣤⠆⠀⣜⢠⡮⠀⠐⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠢⢽⡄⠀⠉⠙⠓⠀⠀⠀⠀⠀⠒⠛⠉⠁⠀⡼⠕⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠱⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠴⣹⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣴⠏⢳⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡴⠋⣷⣄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣄⣴⣾⠟⠁⠀⠀⠹⠀⠀⠀⠀⠀⠀⠀⠀⠀⡸⠁⠀⠈⠙⢿⣦⣄⢤⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣶⣶⣾⣿⣿⣟⣥⣾⠿⠀⠀⠀⠁⠀⠀⠀⠀⠀⠀⠀⠐⠁⠀⠀⠸⢷⣦⣙⣿⣾⣿⣶⣿⣦⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⠶⢶⣤⣾⣿⣿⢿⣿⣿⣿⣿⠿⠹⢿⣿⡟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⣿⣿⠏⠼⢿⣿⣿⣿⡿⢿⣿⣿⣶⣶⠶⠦⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⣀⣴⣿⣿⣶⣤⣿⡿⣿⢁⠄⠇⠻⠿⣟⠂⠀⠀⠩⠽⠒⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⠺⠭⠁⠀⠀⢋⡿⠿⠃⠇⠄⢹⢿⣿⣧⣴⣾⣿⣧⣄⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢰⣾⣿⣿⡏⢿⣿⣿⣿⡇⠈⠈⠀⠀⠀⠀⠨⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠥⠀⢀⡀⠀⠀⠀⢈⣿⣿⣿⣿⠋⡿⢿⣿⣦⠀⠀⠀
⠀⠀⠀⢠⢸⣿⣿⣿⣇⠈⠻⣿⣿⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⣤⣴⣾⣿⣿⣿⣿⠦⠀⠀⠼⣿⣿⡿⠁⢀⣤⣿⣿⡿⢀⠀⠀
⠀⠀⠰⠻⠀⠙⠿⣿⣿⣦⣀⠘⣿⡇⢀⣀⣀⣀⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣤⣤⣴⣶⣶⣴⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣀⣀⠀⣿⡟⢀⣤⣿⣿⡿⠟⠁⠸⠧⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠉⠛⠛⢳⣿⣿⣿⣿⠿⣻⣿⣷⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣴⣾⣿⣿⣿⢿⣿⣿⣿⠹⠿⠛⠻⠟⠛⠛⢻⣿⣿⣿⡻⢿⣿⣿⣿⣶⠛⠛⠋⠁⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⣾⣿⣿⣧⡉⠱⣾⣿⣿⣿⣿⠀⠀⠀⣀⣀⣀⣀⣤⣴⣶⣿⣿⣿⣿⣿⠟⠛⠎⠃⠈⠣⠀⠀⠀⠀⠀⠀⠀⠀⣾⣿⣿⣿⣿⡦⠉⣱⣿⣿⣷⣦⣄⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣇⠉⠈⠻⢿⣦⡉⠻⠿⢛⣉⣤⣄⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠋⠀⠀⠀⠀⠀⠀⢠⣾⣿⣿⣿⣿⠿⣓⣤⣌⣙⠻⠟⠋⣠⣾⠟⠁⠈⣠⣿⣿⣧⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⢠⡿⠟⠿⣿⣿⣷⣶⣶⣶⣿⣿⣿⣿⣿⣿⣿⡿⢿⣿⣿⣿⣿⣿⣿⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠸⣿⣿⣿⣿⠃⢸⣿⣿⣿⣿⣿⣿⣿⣷⣶⣶⣶⣿⣿⡿⠟⢿⣇⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⠈⠙⠿⣿⣄⠙⠛⠿⠿⠿⠿⠟⠋⢀⡌⢿⣿⣿⣿⡟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠙⢿⡇⠀⣄⠉⠛⠿⠿⠿⠿⠟⠛⢁⣾⡿⠛⠉⠀⠀⠀⠈⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⠀⠀⠀⠀⠀⠀⠀⠀⠉⠀⠈⢻⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠃⠀⠈⠁⠀⠀⠀⠀⠀⠀⠀⠊⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡀⠀⠀⠀⠀⠀⠀⠀⠰⣶⣶⠿⠟⠓⠀⠀⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠚⠛⠿⣷⣶⡶⠀⠀⠀⠀⠀⠀⠀⠀⣀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣿⣖⠀⠀⠀⠀⠀⠀⠀⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠁⠀⠀⠀⠀⠀⠀⢐⣿⠇⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
LOGO
            ;;
        5)
            cat << 'LOGO'
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣀⣀⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣤⣴⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣴⣾⢟⣫⢹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⣿⡿⠋⡼⠿⠛⣛⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⢸⣿⡟⠋⢁⣴⣶⣾⡿⠿⣻⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⠇⣿⡿⢁⣴⣿⠟⠉⠁⣐⡚⣛⣛⣛⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡀⣤⣶⣶⣶⣶⣿⣿⣿⣶⣶⣦⣄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣾⣿⣷⣿⠟⣁⣤⣶⣿⠿⠿⠿⠛⢋⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠇⠉⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣿⠏⣽⣿⠿⣿⠟⠋⠉⠀⠀⠀⠤⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢟⡵⢁⡠⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣼⣿⣴⣿⣣⣾⠿⣶⣶⣾⠿⠿⠿⠷⠖⢨⣿⣿⣿⣿⣿⣿⣿⢿⣻⡵⠋⣴⡿⣱⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⣿⣿⣿⣟⣡⣾⠟⠁⠀⣀⣀⣠⣤⣶⣿⣿⣿⣿⠿⣛⣭⠶⠛⠁⣠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡀⣰⣿⣿⣿⣿⣿⣿⣿⡿⠋⠀⠀⠠⡿⠿⠿⠿⠿⠛⢫⣥⡶⠟⠋⠁⣀⡤⢞⣯⣿⣿⣿⣿⣿⣿⣿⣿⠿⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣾⢟⣾⣿⣿⣿⣿⣿⣿⣿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠄⢒⣩⣵⣾⣿⣿⣿⣿⣿⣿⡿⠟⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⣿⡿⣿⣿⣿⣿⣿⠿⣿⠿⠃⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣀⣀⣤⣴⣶⣾⣿⣿⣿⣿⣿⣿⣿⠿⠛⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⢧⣿⣿⣿⣿⣯⠞⠀⠀⠀⢀⣈⣙⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠛⠉⡀⠀⠖⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⣿⣿⡏⠀⠀⠀⣀⣤⣤⣽⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠿⠛⢋⣁⣀⣴⣾⣿⡇⢀⢠⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⣿⣿⣿⠀⡀⠀⠀⠀⠀⠉⠉⠉⠉⠉⠉⠉⠉⠉⠉⠀⠀⣠⣴⣾⣿⣿⣿⣿⠿⣿⡇⢀⡌⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣾⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣄⠀⢻⣿⣿⣿⣿⣿⣴⣾⣿⡷⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⣿⣿⣿⣿⣿⠇⠀⠀⠀⠀⠀⠀⠀⠀⠐⠤⣀⢰⣶⣶⣾⣿⣿⣦⣼⣿⣿⣿⣿⣿⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⣿⣿⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠁⠻⣿⣿⣿⣿⣿⣿⡿⠿⢿⣿⣿⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⣾⣿⣿⣿⣿⣿⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⠿⣿⣿⣶⣤⣶⣿⠿⠋⠀⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠉⠙⠋⠁⠀⢠⣾⣿⠀⠀⠀⠀⠀⣀⣠⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠐⠀⠀⠀⢰⣿⡿⠿⣿⣿⣿⣿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⣷⣦⡀⠀⠀⠀⣄⡀⠀⠀⠀⣀⣴⣿⣿⣿⣧⡀⢤⣶⣿⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⢰⣤⡀⠀⠀⠀⠉⠃⠀⠀⢸⡿⠏⠀⠀⠀⠀⣴⣦⣤⣤⣀⣠⣴⣿⣿⣿⠀⠀⠀⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣆⡈⠻⣿⡏⠀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠈⣿⣿⣷⣶⣶⣶⠆⠀⠀⠀⠀⠀⠀⠀⠀⠸⢿⡏⢿⣿⣿⣟⢿⡟⣿⣿⡇⠀⠾⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⢰⣿⡇⠀⢹⣷⣶⣶⣤⣤⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠘⣿⣿⣿⣿⣿⠀⠀⠀⣿⣿⡟⠉⠀⠀⠀⠈⠣⠀⠻⣿⣿⡀⠳⠘⢿⣷⠘⣶⣤⣄⡈⠉⠛⠻⣿⣿⣿⡟⣉⣩⣤⣶⠂⣼⣿⠀⠀⢈⣿⣿⣿⣿⣿⣿⣿⣶⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠘⣿⣿⣿⡏⢠⡇⢸⣿⣿⠃⠀⢀⡀⢤⡀⠀⠀⠀⠙⣿⣧⠀⠀⠈⢻⣧⠘⢿⣿⣿⣷⣶⣤⣿⣿⣿⣿⣿⣿⣿⡿⢀⣿⣿⠀⠀⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⡇⠀⢹⣿⣿⢇⣾⣧⢸⣿⡟⠀⠀⠲⡌⠀⠙⢦⠀⠀⠀⠈⠉⠀⠀⠀⠀⠙⣷⡈⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⢸⣿⡏⠀⣸⣿⣿⣿⣿⣿⣿⣿⣿⡇⢻⣷⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⢸⣷⠀⢸⣿⣿⣾⣿⣿⣼⡿⠁⠀⠀⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣶⣾⣷⡄⢶⣽⣿⣿⣿⣿⣿⣿⣿⣿⡿⠀⣿⣿⡇⣰⣿⣿⣿⣿⣿⣿⣿⣿⡿⠀⢸⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠈⠻⡆⠘⣿⣿⣿⣿⣿⡿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣀⣀⣈⣿⣿⡿⢸⣿⠹⢿⣿⣿⣿⢸⡿⢋⡇⢰⣿⣿⣧⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⢈⣻⣇⣀⡀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠹⣄⣿⣿⣿⣿⡟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣾⣿⣿⣿⣿⣿⣿⡇⠈⣻⢶⣶⣦⡘⡟⠀⠃⣾⠇⠈⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⠉⠛⠛⣿⣿⡄⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠙⠟⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⠾⠿⠿⢿⣿⣿⣿⣿⣿⡇⠀⣿⣤⡍⣿⣷⡀⢠⣴⣿⣄⠀⢹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⠀⠀⢤⣤⣙⣿⣧⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣶⣿⣿⣿⣿⣿⣿⡇⠀⣿⣿⡧⢘⣿⡇⠈⢿⣿⣿⠀⠈⣿⣿⣿⣿⣿⣿⣿⣿⣿⠸⣿⣿⡀⠀⠀⠙⢿⣿⣿⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠸⣿⣿⢻⣿⣿⣿⣿⣿⡇⠘⠿⠋⠐⠛⠛⠀⠀⠈⠉⠉⠀⠀⢹⣿⣿⣿⣿⣿⡇⣿⣿⡄⢻⣿⡇⣶⣤⣀⠀⠙⢿⣇⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠃⣼⣿⣿⣿⣿⣿⡇⠀⠀⢀⣴⡆⣶⣄⠀⢠⡸⢿⣿⡇⠀⣿⣿⣿⣿⣿⡇⢹⣿⡇⠘⣿⣷⢹⣿⣿⣿⣷⣶⣽⣷⣄⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢠⣿⣿⣿⣿⣿⣿⠃⠀⢸⣿⡿⣡⣿⣿⣷⣸⣿⡄⢿⣷⠀⠸⣿⣿⣿⣿⣇⠈⣿⣧⠀⢹⣿⠘⣿⣿⣿⣿⣿⣿⡟⠋⠁⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠀⠀⠀⠀⣸⣿⣿⣿⣿⣿⣿⠀⠀⠿⠟⣻⣿⣿⣿⣿⣿⣿⣿⣿⣿⡁⠀⢿⣿⣿⣿⣿⠀⢹⣿⠀⠈⣿⡇⠉⠉⠉⠉⠙⠿⣷⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⠀⠀⣴⣶⣿⣿⣿⣿⣿⡇⣿⣿⣿⣿⣿⠀⠸⣿⣿⣿⣿⠀⠘⣿⡆⠀⠸⡇⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⡟⠀⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⠀⢀⣿⣿⣿⣿⣿⣿⠟⠀⠛⠿⣿⣿⣿⡄⠀⢻⣿⣿⣿⡄⠀⢻⡇⠀⠀⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⠃⠀⠀⠀⣾⣿⣿⣿⣿⣿⣿⣿⠀⢸⣿⣿⣿⣿⣟⡁⠀⠀⠀⢀⣄⣙⣻⣀⠀⠈⣿⣿⣿⡇⠀⠘⣿⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡏⠀⠀⠀⢠⣿⣿⠏⡿⠸⣿⣿⣿⠀⠈⢉⣤⣴⣾⣿⣿⣷⡄⢀⣾⣿⣿⣿⣿⡆⠀⢹⣿⣿⡇⠀⠀⠈⢧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⠁⠀⠀⠀⣼⣿⣿⢰⠃⠀⠟⢿⡿⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⡞⣿⣿⣿⣿⣿⡇⠀⠈⣿⣿⣿⠀⠀⠀⠀⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠃⠀⠀⠀⢠⣿⣿⡇⠈⠀⠀⠀⠘⡇⠀⠀⢸⠿⠛⠉⠙⢿⣿⣿⠇⢹⣿⣿⣿⣿⠇⠀⠀⠈⢿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣿⠀⠀⠀⠀⠀⠀⠁⠀⠀⠀⠀⠀⠀⠀⠈⢿⡿⠀⠘⣿⡿⠋⠀⠀⠀⠀⠀⠀⢻⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠃⠀⠀⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
LOGO
            ;;
        6)
            cat << 'LOGO'
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠰⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⡤⠤⠤⢼⡀⠈⠢⢄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡠⠖⠊⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠑⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⠑⠢⢄⣠⠖⠁⠠⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠉⠲⢄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢳⡤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠑⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡠⠖⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠞⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠸⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡜⢠⡎⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢣⣾⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⡲⠿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⢠⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢦⣀⢀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢻⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡀⣰⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠀⠀⠀⠀⠀⣸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢳⠍⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣤⣥⠀⠀⣠⡰⣋⢿⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡟⠀⠀⠀⠀⣤⣤⣤⣤⣄⣠⣄⣀⣠⣄⡀⠀⢠⣾⣿⣿⣿⣿⣿⣿⡏⠁⠙⠈⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢧⡀⠀⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠇⠀⠀⡰⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢤⣀⠴⢌⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⣐⡴⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠉⢹⡸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠘⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠃⣇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡇⠀⠈⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠁⣠⠙⠲⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⠴⠖⠋⠀⣴⡀⠀⠙⢿⣿⣿⣶⣶⣾⣿⣿⠟⠁⠀⣰⣿⠀⠀⠀⠙⠲⣄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡴⠋⠁⠀⠀⠀⠀⠀⣿⣿⡄⠀⠀⠙⢿⣿⣿⣿⠟⠁⠀⠀⣴⣿⣿⡀⠀⠀⠀⠀⠀⠱⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣴⠏⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⡄⠀⠀⠀⠈⠉⠀⠀⠀⢀⣾⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀⢳⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⠞⠁⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⣿⣿⣿⣶⣶⣦⣄⠀⠀⠀⢀⣾⣿⣿⣿⣿⠇⠀⠀⠀⠀⠀⠀⠀⢣⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡴⠛⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣾⣿⣿⣿⣿⣿⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠈⢧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⠯⠤⠤⠤⣶⡶⠖⠀⠀⠀⠀⠀⠀⠀⠈⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠳⣄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⠖⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⠲⢤⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⡴⠚⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣿⣿⣿⡻⣿⣿⣿⣿⣿⣿⣿⣛⣛⡃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠑⠢⢄⡀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⢀⡠⠖⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠟⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠐⠊⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢿⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⢻⣿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⠏⣿⠈⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
LOGO
            ;;
        7)
            cat << 'LOGO'
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⣤⣤⣴⣒⣀⣀⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣄⣠⣤⣷⣶⣾⣿⣿⣿⣿⣿⣿⣿⣿⣷⣦⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⡿⢫⠿⠻⠟⠛⡛⠻⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⣤⡟⠸⠁⠀⢀⣀⣿⣿⣿⣿⣿⣿⣿⣿⣿⢿⣿⣿⣿⣿⣿⣿⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⡿⠓⠀⢀⣴⣿⣷⡆⠀⢐⣾⣿⣿⠿⠿⠿⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡷⠤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⢰⠀⠀⣿⠿⣿⣿⡇⡀⢒⣶⣶⣶⠶⢿⣷⣶⣤⡙⣿⣿⣿⣿⣿⣿⣿⣿⣦⣀⣀⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠇⢰⣧⢶⣿⣿⣷⡀⠀⠀⠀⡰⠒⠲⣄⢙⢿⣿⣜⣿⣿⣿⣮⣙⠿⢿⣿⣍⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡠⠐⠋⠀⣸⠃⠀⠛⢿⣿⣿⣦⠢⡀⢧⡀⠀⢸⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣟⠷⠦⠤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠃⠀⠀⠀⠁⠀⠀⠀⢠⣿⣿⣿⣇⣧⣿⠇⢀⡞⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢶⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⡄⠀⣿⣿⣿⣿⣿⣿⣿⡌⠋⡴⣻⣿⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣟⣿⣧⠹⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⣟⠳⣸⣿⣿⣿⢿⣿⣿⣿⡇⠘⠁⡿⢿⣄⠻⣿⣯⠻⣿⣿⣿⣿⣿⣿⣌⠳⠤⠤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⠋⠀⣴⣿⠿⠋⢡⣿⣿⣿⣿⡇⠀⢘⠁⠈⠿⠳⣌⢻⡆⠈⢿⣿⣷⣝⠿⣿⣷⣶⡤⠆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⣿⣿⡿⠋⠀⠀⣈⠂⠀⢀⣀⠈⣾⠃⠉⡒⠺⠽⣿⠳⣦⡉⠅⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⡿⠋⠀⠀⡠⢊⣥⠖⠋⠁⠀⠈⠁⠀⠀⠀⠉⠑⠲⢄⠘⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠹⠿⠋⠀⠀⠀⣨⣶⠿⠷⠒⠛⠋⠉⠉⠉⠉⠉⠉⠙⠛⠓⠲⠤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣈⣥⣤⣶⣶⣶⠿⠿⠿⠿⠿⠿⠿⠿⢿⣿⣿⣿⣶⣶⣦⣤⣀⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⣴⣶⣿⣿⣿⣿⣿⡿⠿⠶⠶⠆⠀⠀⠀⠀⠀⠤⢤⣶⣶⣾⣿⣿⣿⣿⣿⣿⣿⣷⣶⣤⣄⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⣴⣶⣿⣿⣿⣿⣿⣛⠛⠻⠤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠛⠛⠛⠛⠛⠛⢛⣻⣿⣿⣿⣿⣿⣿⣷⣶⣤⣄⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣴⣤⣤⣙⠻⢿⣿⣿⣿⣿⣛⠛⠻⠿⣿⣶⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⣿⣿⣿⣿⣿⣿⣿⢿⣿⣿⣿⢃⣦⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⡿⠟⠿⣿⣦⡈⠃⠈⠙⠿⣷⡄⠀⠀⠈⠉⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠛⠋⣹⡿⠋⢹⠏⢸⣿⣿⠃⣼⣿⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣏⣀⠀⠀⠈⠙⠿⣦⠀⠀⠀⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠎⠀⠘⢡⠏⠘⢁⣿⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⡿⠿⢶⡄⠀⠀⠈⢧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡞⠀⠀⠈⠉⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⣤⣤⣤⣤⣤⠄⠀⢀⣤⣴⣶⣶⣦⣤⡀⠀⠀⢤⣤⣤⣤⣤⣤⣤⠀⢠⣤⣤⣤⣤⡤⠤⣤⣤⣤⣤⣤⣤⣤⣤⣤⠄⢤⣤⣤⣤⣤⣤⣤⣤⣤⣀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⡏⠀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣦⠀⢸⣿⣿⣿⣿⣿⡇⠀⢰⣿⣿⣿⡟⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⡆⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⡇⢰⣿⣿⣿⣿⠁⠈⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⣿⡇⢀⣿⣿⣿⡿⠀⠀⠀⣿⣿⣿⣿⡇⠀⠀⠀⠈⠣⢸⣿⣿⣿⣿⠀⠙⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⣿⡇⣼⣿⣿⣿⠁⠀⠀⠀⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⠇⠀⠀⠀⠀⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⣿⣿⣿⣿⡏⠀⠀⠀⠀⠀⣿⣿⣿⣿⣇⣀⣠⣾⠀⠀⢸⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⣿⣿⣿⣿⣧⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⢸⣿⣿⣿⣿⣶⣾⣿⣿⡿⠟⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⡆⠀⠀⠀⠀⣿⣿⣿⣿⡏⠉⠉⠻⠀⠀⢸⣿⣿⣿⣿⢿⣿⣿⣿⣷⣄⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⣿⡟⣿⣿⣿⣿⡀⠀⠀⠀⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⠀⠈⣿⣿⣿⣿⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢠⣾⣿⣿⣿⡄⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⣿⡇⠸⣿⣿⣿⣧⠀⠀⠀⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⣾⣿⣿⣿⡿⠃⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⣿⡇⠀⢿⣿⣿⣿⡆⠀⠀⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢹⣿⣿⣿⣇⣀⣿⣿⣿⣿⡇⠸⣿⣿⣿⣿⡀⢀⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⣿⡇⠀⠘⣿⣿⣿⣿⡀⠀⣿⣿⣿⣿⡇⠀⠀⠀⣀⡼⢸⣿⣿⣿⣿⠀⠀⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠈⠻⣿⣿⣿⣿⣿⣿⣿⡟⠀⠀⠹⣿⣿⣿⣿⣿⣿⣿⣿⠟⠀⢸⣿⣿⣿⣿⣿⡇⠀⠀⢹⣿⣿⣿⣧⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⠀⠀⢸⣿⣿⣿⣷⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠈⠛⠿⠿⠿⠛⠉⠀⠀⠀⠀⠈⠙⠻⠿⠿⠟⠛⠁⠀⠐⠛⠛⠛⠛⠛⠛⠛⠂⠀⢸⣿⣿⣿⣿⡞⠛⠛⠛⠛⠛⠛⠛⠛⠛⠓⠛⠛⠛⠛⠛⠓⠀⠈⠻⣿⣿⣿⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⠿⣧⡀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⣧⣀⣀⣾⣿⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⠿⠿⠿⠛⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
LOGO
            ;;
        8)
            cat << 'LOGO'
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣤⣴⣶⡆⢰⣶⣶⣤⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣴⣿⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⣷⣤⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣴⣾⡇⢸⣿⣿⣿⣿⣿⣿⡄⢠⣿⣿⣿⣿⣿⣿⡇⣿⣶⣤⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣴⣿⣿⣿⣿⠁⣾⣿⣿⣏⢸⣿⣿⡇⢸⣿⣿⡇⣿⣿⣿⡇⢹⣿⣿⣿⣿⣶⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⣾⠀⢸⣿⣿⣿⣿⡟⠀⣿⣿⣿⡇⢸⣿⣿⡇⢸⣿⣿⡇⢹⣿⣿⣧⠸⣿⣿⣿⣿⣿⡇⢸⣦⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣾⣿⣿⠀⢸⣿⣿⣿⣿⡇⢠⣿⣿⣿⡇⢸⣿⣿⡇⢸⣿⣿⡇⢸⣿⣿⣿⡆⢻⣿⣿⣿⣿⣇⠀⣿⣿⣇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⠀⣾⣿⣿⣿⣯⠀⠸⣿⣿⣿⡇⢸⣿⣿⡇⢸⣿⣿⣿⠈⣿⣿⣿⣷⠈⣿⣿⣿⣿⣿⠀⢹⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⠀⣿⣿⣿⣿⡿⠀⣾⣿⣿⣿⠇⢸⣿⣿⡇⢸⣿⣿⣿⠀⣿⣿⣿⣿⣇⢸⣿⡇⣿⣿⡇⠸⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⣿⣿⠀⣿⡿⣾⣿⡇⢀⣿⣿⣿⣿⠀⢸⣿⣿⡇⢸⣿⣿⣿⠀⣿⣿⣿⣿⣿⠘⣿⣇⠸⣿⣿⡀⢹⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⣿⢸⣿⠇⣿⣿⠀⢸⣿⣿⣿⡿⠀⣿⣿⣿⡇⠀⣿⣿⣿⠀⢻⣿⣿⣿⣿⠀⣿⣿⡄⢻⣿⣷⡄⢿⣷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⡇⣿⣿⣾⡿⢰⣿⡏⠀⣾⣿⣿⣿⡇⠀⣿⣿⣿⠇⠀⣿⣿⣿⡆⢸⣿⣿⣿⣿⡀⢻⣿⣧⠀⢻⣿⣧⠸⣿⣇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⣿⠁⣿⣿⣿⠇⣸⣿⡇⢰⣿⣿⣿⣿⠃⢸⣿⣿⣿⠀⢀⣿⣿⣿⡇⠈⣿⣿⣿⣿⡇⢸⣿⣿⡆⠈⠟⣿⡄⣿⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⡏⢠⣿⣿⡟⠀⣿⣿⠁⣾⣿⣿⣿⣿⡀⢸⣿⣿⣿⡄⢸⣿⣿⣿⡇⢀⣿⣿⣿⣿⣿⠈⣿⣿⢋⠀⠘⣿⣷⢹⣿⣿⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⠁⢸⣿⣿⡇⠀⡿⠟⠀⣿⣿⣿⣿⣿⣷⣸⣿⣿⣿⡇⢸⣿⣿⣿⣇⣾⣿⣿⣿⣿⠿⠂⢻⣿⣿⡇⠀⢻⣿⣯⣿⣿⣷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⡟⠀⣿⣿⣿⠃⠈⠀⠀⠀⠈⠛⢿⣿⣿⣿⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⣿⣿⣿⠟⠁⠀⠀⠀⠙⠿⣿⡀⠸⣿⣿⣿⣿⣿⣇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⠃⢀⣿⠿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠙⢿⣿⣿⣿⣿⣿⡇⢸⣿⣿⣿⣿⣿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠈⠃⠀⢻⣿⣿⣿⣿⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⣿⣿⠏⠀⠜⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢿⣿⣿⣿⠀⢸⣿⣿⣿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢿⣿⣿⣿⣿⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⢀⣿⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣤⣤⣄⡀⠀⠀⠀⠀⠻⣿⣿⡅⢸⣿⡿⠃⠀⠀⠀⠀⣀⣀⣤⡄⠀⠀⠀⠀⠀⠀⠀⠀⠙⠛⣿⣿⣿⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⢀⣾⣿⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⠻⠿⠷⠦⠄⠀⠀⠘⢿⡇⢸⡟⠀⠀⠀⢤⣶⣿⠿⠟⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢿⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⣼⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⡇⠸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣾⠀⠀⠀⠀⠀⠀⠀⠀⠹⣿⣧⣄⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⢰⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡆⢸⣷⡄⢤⣤⡄⢠⣄⡀⢀⣠⣤⣤⠀⢀⣤⣄⣀⣀⡀⣀⣀⠀⣀⣤⢰⣶⣿⣿⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣿⣇⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢠⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣧⠀⣿⡇⢸⣿⡇⠸⣿⣿⠈⣿⣿⣿⠀⣼⣿⣿⣿⣿⠇⣿⣿⠀⣿⡇⢸⣿⣿⣿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣿⡄⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢸⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⡀⢹⣧⠸⣿⣿⡀⣿⣏⠀⠿⣿⣿⠀⣿⣿⠁⣿⣿⠀⣿⣿⠀⣿⠇⠛⣿⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢹⣿⣿⡀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⢸⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣧⣿⡿⠀⣿⣿⡇⣿⣿⠀⢿⣿⣿⡆⢿⣿⡀⣿⣿⠀⣿⡏⠀⣿⠀⠀⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⡇⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠈⣿⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢹⣿⣿⡁⠈⣿⣿⣧⠘⣿⡇⢸⣿⣿⡇⣾⣿⠇⣿⡏⠀⣿⣧⣼⡏⠀⢸⡿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⠁⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠘⢿⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠸⣿⡏⢿⣦⢸⣿⣿⠀⣿⡇⢸⣿⣿⡇⢿⣿⠀⠻⠇⠀⣿⡿⣿⣷⠀⠈⣷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⡟⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠻⣿⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢿⡌⣿⡘⣿⢸⣇⢿⣷⢸⣿⣿⡇⢸⣿⠈⣷⡆⢠⣿⠇⢹⡟⠀⢰⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣾⣿⠟⠁⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⢹⡇⢿⡇⢿⣾⣿⡀⢿⣿⣷⢸⣿⠀⣿⡇⢸⣿⠀⣿⡇⠀⡾⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⡿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠿⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠳⢸⣧⢸⣿⣿⡇⢸⣿⣿⢸⣿⢠⣿⡇⢸⣿⠀⣿⠃⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣴⠿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⢦⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⠀⣿⣿⡇⢸⣿⡇⢸⣿⠈⣿⡇⢸⡇⠰⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⠾⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⠦⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢿⣧⢸⣿⡇⢸⣿⢰⣿⠃⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡤⠞⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠂⠄⠀⠀⠀⠀⠀⠀⠀⠀⠙⠈⣿⡇⢸⣿⣿⠟⠀⠀⠀⠀⠀⠀⠀⠀⠠⠐⠈⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⣇⢸⠿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
LOGO
            ;;
        9)
            cat << 'LOGO'
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⣶⣶⣤⣀⠀⣼⣿⣷⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠄⣴⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⣿⣿⣿⣿⣿⣿⣿⣶⣿⣿⣿⣷⣄⠀⠀⠀⠀⠀⠀⠀⠔⠁⣸⣿⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣄⠀⠀⠀⢠⠊⠀⠀⣿⣿⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠟⠛⠛⠉⠉⠉⠉⠉⠑⢄⠀⠁⠀⠀⢰⣿⣿⣿⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⡾⠛⢻⣿⣿⣿⣿⣿⠟⠋⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠀⠀⠀⠸⠿⠿⠿⠿⢿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠰⣤⡉⠁⠒⠒⠤⠄⣀⡀⠸⢇⠀⢸⣿⡿⠟⠉⠀⠀⠀⠀⠀⠀⠀⢀⣠⣤⣶⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠿⠟⠛⣃⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⢹⣿⣷⣄⠀⠀⠀⠀⠈⠉⠒⠤⣀⠉⠀⠀⠀⠀⠀⠀⢀⣠⣴⣾⣿⣿⣿⣿⣿⣿⡿⠿⠟⠛⠋⠉⠉⠀⠀⠀⠀⣠⣾⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠄⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠸⣿⣿⣿⣿⣄⠀⠀⠀⠀⠀⠀⠀⠙⠢⣄⠀⣀⣤⣾⣿⣿⣿⡿⠿⠛⠋⠉⠁⣀⣤⣤⣴⣶⠀⠀⠀⠀⠀⣤⣾⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣷⣄⠀⠀⠀⠀⠀⠀⣠⣴⣾⠿⠿⠛⠉⠁⠀⠀⠀⠀⠀⠀⠀⠙⣿⣿⣿⣿⣄⠀⠀⠀⠀⢜⣿⣿⡿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⡷⠀⣀⡤⠶⠛⠋⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⠀⠸⠿⠿⠿⠿⠀⠀⠂⠉⠁⠀⠀⠀⣤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⡟⡋⠵⠒⠉⠁⠀⠀⠀⠀⠀⠀⠀⢀⠀⠠⠄⠀⠒⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⠀⠀⠀⠀⠀⠀⠀⠀⡙⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣷⣦⣤⣀⣀⠀⠀⠀⠀⠀⠀⠂⠈⠀⠀⠀⣴⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠸⣿⣇⠀⠀⠀⠀⠀⠀⠀⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⣿⣿⠿⠛⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢹⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣆⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢻⣿⣿⣿⣿⣷⡀⢀⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢡⡆⠀⠀⠀⠀⠀⠀⠀⠀⣀⣼⡏⠑⠒⠂⢸⣷⣤⡀⠀⠓⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢆⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢿⣿⣿⣿⣿⣿⣿⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠀⠀⠀⠀⠀⢀⣠⣬⣿⣿⣿⣶⣤⣴⣿⣿⣷⣦⠀⠠⠌⠓⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠿⣿⣿⣿⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠀⠀⢀⣤⣶⣾⣿⣿⣿⣿⣿⣿⡿⢿⣿⣿⡗⠀⣤⣶⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠄⠀⠀⠀⠀⢠⢿⣻⣽⣾⣿⣿⣿⣿⣛⣭⣈⡁⠒⠾⠶⠄⠛⠿⢛⣛⣀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡠⠀⠀⠀⠀⠀⠀⠄⠂⠁⠀⠀⠀⠀⠀⠀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠃⢠⣶⣶⠄⠀⠉⠛⠻⠿⣿⣿⣶⣶⣦⣤⣤⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠜⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣿⣿⣿⣿⣿⣿⣿⠿⠛⠁⠀⠀⠈⢫⣶⣿⡿⠿⢷⣿⡀⠀⠈⠉⠙⠛⠻⠃⠈⠿⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⢙⡛⠋⠉⠁⠀⠀⠀⠀⠀⢠⣾⣜⠋⣵⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣷⣤⣄⣀⡀⢾⣿⣿⡅⣢⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣧⣍⣉⣽⣿⣿⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣿⣿⠁⠈⠁⠪⠝⠘⠁⠀⠀⠀⠀⠀⠀⠀⠘⢿⣿⣿⣿⣿⣿⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⡯⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠀⠀⠀⠀⣠⣤⣦⣄⡀⠀⠀⠀⠀⠀⠈⠂⠈⠉⠙⠛⠈⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⣾⣿⣻⣿⣿⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⢿⣿⣿⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠹⠿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
LOGO
            ;;
        10)
            cat << 'LOGO'
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣿⣦⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⢾⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣿⠈⠻⣷⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⡿⠃⢸⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣿⠀⠀⠘⢿⣷⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣴⡿⠋⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⠀⠙⢿⣷⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣾⣿⠟⠁⠀⠀⠀⣿⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⢸⡇⠀⠀⠠⠀⠀⠹⣿⣿⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣾⣿⡟⠁⠀⠀⠀⠀⠀⡏⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠘⡇⠀⠀⠷⡀⢀⠀⠈⠻⣿⣿⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣾⣿⡿⠋⠀⠀⠀⠀⠀⠀⢰⡇⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⣇⠀⢀⠀⠈⢀⠑⢄⠀⠙⢿⣿⣿⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣾⣿⣿⠟⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⠀⠀⢱⢸⠀⡄⠀⠙⣯⠿⢿⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣾⣿⣿⡿⠁⠀⠀⠀⠐⠀⠀⠀⠀⠀⢸⠁⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢿⠀⢀⠀⠐⠦⢸⢸⠀⡇⠀⠀⠈⠣⠀⠁⠛⡖⠒⠖⡖⠒⠲⠶⠶⠶⣦⢠⡖⠶⠖⠒⠒⠒⠶⠒⠂⣿⣿⣿⣿⠋⠀⠀⠀⠀⠀⠀⠠⠆⠀⠀⠀⣸⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢸⡀⠀⠘⢄⡀⠘⢸⠀⡇⠀⠀⠀⠀⠑⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡿⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⡠⠂⠀⠀⡿⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢠⡟⠂⠀⢄⠘⠦⡈⠢⡑⠀⠀⠀⠀⠀⠈⠄⠀⠀⠀⠀⠀⠀⠀⠀⢠⡀⢸⣤⠀⠀⠀⠀⠀⠀⠀⠀⣿⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠊⢀⠀⠀⢚⡄⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠸⣇⠀⠀⠀⠑⢄⠈⠂⠈⠀⠀⠀⠀⠀⠀⠐⠀⠀⠀⠀⠀⠀⠀⠀⢸⡆⢸⡇⠀⠀⠀⠀⠀⠀⠀⠀⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⠀⠁⠀⠀⢸⡇⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⢠⢄⠐⠄⠀⠀⠀⠀⠀⠀⠠⠀⠀⢉⠀⠢⡀⠀⠀⠀⢸⠀⠀⡇⠀⠀⠀⠀⡠⠂⣨⠀⠁⠠⠀⠀⠀⠀⠀⠀⠀⠂⢀⠄⠀⠀⠀⣸⠇⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢻⣄⠀⠀⠀⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢄⠀⠑⢄⠈⡆⠀⠀⢸⠀⠀⡇⠀⠀⢠⠊⡠⠊⠀⡠⠂⠀⠈⠂⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⢠⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠻⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣷⡦⠀⠇⡇⢠⠄⠈⠀⠀⡇⠀⢤⢸⠀⡇⢠⡜⠀⠀⠀⠀⠀⡀⠀⠀⠀⠀⠀⠀⠀⠀⢰⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠀⠀⢀⡀⠀⠀⠄⡇⢸⠀⠀⠀⠀⠃⠀⠸⠘⠀⡇⠀⢀⣀⠀⠀⢀⠔⠁⠀⠀⠀⠀⠀⠀⠀⠀⠈⡿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⡇⢀⠄⠀⠀⠀⠀⠀⠀⠀⠀⠈⠳⣄⠈⡇⠀⠀⠄⠇⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠇⠀⠀⡇⢀⠔⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣷⠃⠀⠀⠀⠀⠀⣀⠀⠀⠀⠀⠀⢸⠀⠳⣄⠀⠀⠂⠈⠂⠀⠀⠀⠂⠀⠂⡠⠊⠀⣠⠜⠁⣸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢦⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⡟⠁⠀⠀⠀⠀⠀⠀⠀⠉⠒⠦⢄⣀⠈⠓⠀⠈⠳⣄⠀⢰⠀⠀⠀⠀⠀⠀⠈⠀⢀⠔⠁⠀⠐⠁⠀⡀⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠹⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠘⢏⠀⠀⠀⠀⠀⠀⠀⢀⠀⠠⣄⣠⣀⠈⠛⠦⣄⠀⠀⠈⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡤⠚⠁⢀⢀⣀⡤⠀⠀⠀⠀⠀⠀⠀⠀⠀⢘⠇⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⠑⠄⠀⠀⠀⢠⠀⠀⣆⠀⣿⣿⣿⣇⠀⣤⠈⠳⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⠀⠀⡴⠋⣠⡀⢨⣿⣿⣿⠃⢠⠂⠀⠠⠀⠀⠀⠀⠐⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠣⡀⠀⠀⠀⠀⠣⡀⠈⢷⡌⠿⣿⣿⣿⣿⣷⡄⠙⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠎⢀⣴⣿⣿⣿⣿⡿⢃⡴⠋⠀⡔⠁⠀⠀⠀⠀⡴⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣼⠢⠀⠀⠀⠀⠈⠢⣀⠙⠷⣮⣝⣛⠛⠛⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⠛⣛⣫⡥⠶⠋⢀⡴⠊⠀⠀⠀⠀⠀⢊⣤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢶⣄⠀⠀⠀⠀⠀⠀⠉⠢⠤⣉⠉⠉⠉⠳⡄⠀⠀⠀⠀⠀⢄⣠⡀⠀⠀⠀⠀⢀⠞⠛⠉⠉⢀⠠⠔⠊⠁⠀⠀⠀⠀⠀⢀⡴⠛⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⢿⣆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⢠⣾⣿⣿⣿⣆⢠⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢐⡿⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠓⢄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣽⣿⣿⣿⣿⣿⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠔⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⣀⠠⠤⠀⠒⠒⠒⠒⠒⠒⠒⠒⠓⠦⡤⢀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⠠⠤⠖⠒⠒⠒⠒⠒⠒⠒⠒⠀⠠⠤⢀⡀⠀⠀⠀⠀
⠀⠀⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⡀⠀⠀⣀⡀⠀⠀⣀⡀⠀⠁⠒⠄⣀⠀⠀⠀⠠⢚⠛⠻⠟⠛⠛⠂⠀⠀⠀⢀⡠⠐⠂⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⢀⠠⠠⠔⠒⠈⠉⠀⠀⠀⠀⠀⠉⠉⣀⣀⠀⠀⢤⠀⠉⠀⠀⠀⠀⠀⠀⠀⢸⠆⠀⡮⠀⠊⠀⠀⠀⠀⠀⠁⠁⢠⠄⠀⢀⣀⡀⠀⠀⠀⠀⠀⠀⠈⠉⠐⠂⠤⠀⣀⠀⠀⠀⠀⠀
⠀⠀⠀⠐⠈⠀⠀⠀⠀⠀⠀⢀⡀⠄⠀⠐⠂⠉⠁⠀⠀⣀⠠⠀⠃⡀⠀⠠⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⡀⠂⠐⠁⠠⢀⡀⠀⠀⠉⠁⠀⠀⠀⠄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠄⠂⠈⠁⠀⠀⠀⠀⢀⠤⠂⠀⠁⠀⠀⠀⠀⠈⠀⠄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠄⠀⠠⡀⠀⠀⠀⠀⠀⠂⠀⠀⠀⠀⠀⠀⠀⠀⠠⠄⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⠐⠀⠀⠀⠀⠀⠀⠀⠔⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⠄⠀⠀⠀⠀⠀⠀⠐⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠐⠁⠀⠀⠀⠀⠀⠀⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⢀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠊⠀⠀⠀⠀⠀⠀⠀⢀⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
LOGO
            ;;
        11|*)
            cat << 'LOGO'
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⡒⡆⠀⠀⠀⠀⠀⠀⠀⠀⢰⢒⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⣄⡀⠀⠀⠀⠀⠀⠀⢀⣠⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣇⡀⠀⠀⠀⠀⠀⠀⢀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⣾⡦⡀⠀⠀⢀⢴⢵⠓⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⡇⠀⠀⢸⠏⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠶⢦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡤⠲⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠤⣜⠦⠾⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠷⠴⢣⠤⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠻⣄⣼⠀⠀⠈⠲⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡴⠀⢀⣠⣇⠀⠀⣸⣄⡀⠀⢦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠔⠁⠀⠀⡣⣠⠞⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠑⢄⡀⠀⠈⠳⣄⠀⠀⠀⠀⠀⢀⡴⢋⡤⠀⡇⠀⠀⡇⢸⠀⠀⢘⠄⢤⡙⢦⡀⠀⠀⠀⠀⠀⢀⠔⠁⠀⠀⡠⠊⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠑⢤⡀⠀⠈⠳⣄⠀⢀⡴⢋⡴⢋⡤⠀⠑⡶⡖⠁⠈⢲⢶⠊⠀⢤⡙⢦⡙⢦⡀⠀⣀⠔⠁⠀⠀⡠⠊⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠑⢦⡀⠀⠈⡇⢸⡴⢋⡴⠋⣤⠀⠀⡇⡇⠀⠀⢸⢸⠀⠀⣤⠙⢦⡙⠦⡅⢰⠁⠀⠀⡀⠊⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⠞⣛⣛⣛⣻⣛⣛⡇⢸⡴⠋⡠⠊⠁⠀⠀⡇⡇⠀⠀⢸⢸⠀⠀⠀⠑⢄⠙⢦⡁⢸⢛⣛⣟⣛⣛⡛⠳⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⠞⣡⠜⠉⣩⣭⣽⣭⣍⡇⢸⡤⠋⠀⠀⠀⠀⠀⡇⡇⠀⠀⢸⢸⠀⠀⠀⠀⠀⠑⢤⡁⢸⣩⣭⣯⣭⣍⠉⠳⣄⠓⢄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⠞⣡⠞⠁⠀⠀⠈⠁⢸⠀⠀⡇⢸⠀⠀⠀⠀⠀⠀⠀⡇⡇⠀⠀⢸⢸⠀⠀⠀⠀⠀⠀⠀⠁⢸⠀⠀⡇⠀⠁⠀⠀⠈⠳⣄⠑⢄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠞⣡⠞⠁⠀⠀⠀⠀⠀⠀⢸⠀⠀⡇⢸⠀⠀⠀⠀⠀⠀⠀⠇⠇⠀⠀⠸⠸⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⡇⠀⠀⠀⠀⠀⠀⠈⠳⣄⠑⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⡧⢾⠀⢀⣾⠛⠛⠛⠛⠛⠛⠛⠛⠛⠛⠛⠛⠛⠛⣷⡀⠀⠰⢼⠀⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⢸⡠⠊⡇⢸⠀⢻⣇⠀⠀⠀⠀⢰⣏⣀⣀⣹⡆⠀⠀⠀⠀⣸⡟⠀⠀⢸⠑⢄⡇⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⢀⡇⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⡇⢸⠀⠀⠻⣦⠀⠀⣴⠾⢷⡭⢬⡾⠿⣦⠀⠀⣴⠟⠀⠀⠀⢸⠀⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⢸⡀⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢰⠟⠉⠛⣆⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⡇⢸⠀⠀⠀⠹⣧⡀⠁⠸⣧⣹⣎⣴⠇⠈⠀⣼⠏⠀⠀⠀⠀⢸⠀⠀⡇⠀⠀⠀⠀⠀⠀⠀⣰⠛⠉⠻⡆⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠸⣦⣀⣠⠟⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⡇⢸⠀⠀⠀⠀⠘⣷⡀⠠⠴⠟⠻⠦⠄⢀⣾⠋⠀⠀⠀⠀⠀⢸⠀⠀⡇⠀⠀⠀⠀⠀⠀⠀⠹⣄⣀⣴⠇⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠉⡇⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⡇⢸⠀⠀⠀⠀⠀⠈⢷⡄⠀⠀⠀⠀⢠⡾⠃⠀⠀⠀⠀⠀⠀⢸⠀⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⢸⠉⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⢸⠑⢄⡇⢸⠀⠀⠀⠀⠀⠀⠈⢻⣄⠀⠀⢠⡿⠁⠀⠀⠀⠀⠀⠀⠀⢸⡠⠊⡇⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⡗⠖⠀⠀⠀⠀⠀⠀⠀⡆⠻⠶⠶⠟⢱⠀⠀⠀⠀⠀⠀⠀⠰⢺⠀⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢄⠙⢦⡀⠀⠀⠀⠀⠀⠀⢸⠀⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⡇⡇⠀⠀⢸⢸⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⡇⠀⠀⠀⠀⠀⠀⢀⡴⠋⡠⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠑⢄⠙⢦⡀⠀⠀⠀⠀⢸⠀⠀⡇⢀⠀⠀⠀⠀⠀⠀⠀⡇⡇⠀⠀⢸⢸⠀⠀⠀⠀⠀⠀⠀⣀⢸⠀⠀⡇⠀⠀⠀⠀⢀⡴⠋⡠⠊⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠑⢤⡙⢦⣀⣙⣛⣻⣛⣋⡇⢘⠓⣄⠀⠀⠀⠀⠀⡇⡇⠀⠀⢸⢸⠀⠀⠀⠀⠀⣠⠞⡁⢸⣙⣛⣟⣛⣋⣀⡴⠋⡠⠊⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢦⣭⣭⣭⣽⣭⣭⡇⢘⠳⣄⠑⢄⠀⠀⠀⡇⡇⠀⠀⢸⢸⠀⠀⠀⣠⠞⣡⠞⡃⢸⣭⣭⣯⣭⣭⣭⡤⠊⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠔⠁⠀⠀⡇⢘⠢⡈⠳⣄⠛⠀⠀⡇⡇⠀⠀⢸⢸⠀⠀⠛⣠⠞⢡⠔⡃⢸⠀⠀⠀⠣⢄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⠒⠁⠀⠀⡠⠊⠀⠈⠲⡌⠳⣌⠓⠀⡠⠷⠧⡀⢀⡼⠾⢄⠀⠚⢡⠖⢡⠖⠁⠀⠑⢦⠀⠀⠀⠓⢄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⠊⠁⠀⠀⡠⠊⠀⠀⠀⠀⠀⠈⠳⣌⠳⠀⡁⠀⠀⡇⢸⠀⠀⢈⠀⠞⣡⠞⠁⠀⠀⠀⠀⠀⠉⢦⡀⠀⠀⠑⢄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⠛⢺⠀⠀⢀⠠⠊⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠳⠀⠈⠑⡏⠀⠀⢹⠊⠁⠀⠾⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⠦⡀⠀⠀⡕⠛⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⠒⢫⠴⢴⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⡦⠶⡝⠒⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⠦⠞⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠳⠴⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡠⡇⠀⠀⢸⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡠⢪⠂⠁⠀⠀⠈⠚⡵⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⡎⠁⠀⠀⠀⠀⠀⠀⠈⢹⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⠋⠁⠀⠀⠀⠀⠀⠀⠈⠛⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⠥⠇⠀⠀⠀⠀⠀⠀⠀⠀⠸⠬⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
LOGO
            ;;
    esac
    printf "${NC}\n"
}

futuristic_loader() {
  local label="$1"
  local frames=("⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏")
  local width=20

  echo ""
  for ((step=0; step<=width; step++)); do
    local pct=$(( step * 100 / width ))
    local filled=""
    local empty=""
    local f_char="${frames[$((step % ${#frames[@]}))]}"

    for ((k=0; k<step; k++)); do filled+="█"; done
    for ((k=step; k<width; k++)); do empty+="░"; done

    printf "\r ${C}%s${RST}${M}[${C}%s${D}%s${M}]${RST} ${G}%3d%%${RST} ${W}%s${RST}" \
      "$f_char" "$filled" "$empty" "$pct" "$label"
    sleep 0.02
  done
  echo ""
}

codex_ascii_banner() {
  clear
  echo -e "${C}==========================================${RST}"
  echo -e "${C} ██████╗  ██████╗  ██████╗  ███████╗ ██╗  ██╗${RST}"
  echo -e "${C}██╔════╝ ██╔═══██╗ ██╔══██╗ ██╔════╝ ╚██╗██╔╝${RST}"
  echo -e "${C}██║      ██║   ██║ ██║  ██║ █████╗    ╚███╔╝ ${RST}"
  echo -e "${C}██║      ██║   ██║ ██║  ██║ ██╔══╝    ██╔██╗ ${RST}"
  echo -e "${C}╚██████╗ ╚██████╔╝ ██████╔╝ ███████╗ ██╔╝ ██╗${RST}"
  echo -e "${C} ╚═════╝  ╚═════╝  ╚═════╝  ╚══════╝ ╚═╝  ╚═╝${RST}"
  echo -e "${M}        ██████╗  ██████╗ ${RST}"
  echo -e "${M}        ██╔══██╗ ██╔══██╗${RST}"
  echo -e "${M}        ██████╔╝ ██║  ██║${RST}"
  echo -e "${M}        ██╔══██╗ ██║  ██║${RST}"
  echo -e "${M}        ██████╔╝ ██████╔╝${RST}"
  echo -e "${M}        ╚═════╝  ╚═════╝ ${RST}"
  echo -e "${C}==========================================${RST}"
  echo -e "${Y}     [ CODEX BD // TERMUX-STYLE STUDIO ]${RST}"
  echo -e "${W}      Dev : ${G}Khokon Talukdar${RST}"
  echo -e "${C}==========================================${RST}"
}

in_script_prompt() {
  local short_dir="${PWD/#$HOME/~}"
  printf "${C}[TERMUX-STYLE]${RST}${G}%s${RST}${W}> ${RST}" "$short_dir"
}

hex_to_rgb() {
  local h="${1#\#}"
  r=$((16#${h:0:2}))
  g=$((16#${h:2:2}))
  b=$((16#${h:4:2}))
}

swatch() {
  local r g b
  hex_to_rgb "$1"
  printf "\033[48;2;%d;%d;%dm  \033[0m" "$r" "$g" "$b"
}

apply_theme() {
  local idx="$1"
  local entry="${THEMES[$idx]}"
  IFS='|' read -r name bg fg cur <<< "$entry"

  futuristic_loader "Applying ${name}..."

  cat > "$COLORS_FILE" <<EOL
# Theme #$((idx + 1)):$name
background=$bg
foreground=$fg
cursor=$cur
EOL

  termux-reload-settings 2>/dev/null || true
  echo -e " ${G}[OK]${RST} #${W}$((idx + 1))${RST} ${C}${name}${RST} $(swatch "$bg") ${Y}${bg}${RST}"
}

apply_font_file() {
  local src="$1"
  local label="$2"

  if [ ! -f "$src" ]; then
    echo -e " ${R}[ERR]${RST} Font file not found."
    return 1
  fi

  futuristic_loader "Loading ${label}..."
  cp "$src" "$FONT_FILE"
  termux-reload-settings 2>/dev/null || true
  echo -e " ${G}[OK]${RST} Font: ${C}${label}${RST}"
  echo -e " ${Y}0123456789 ABCDEFG -> != === => {CODEX BD}${RST}"
}

background_color_menu() {
  local page=1
  local per_page=25
  local total=${#THEMES[@]}
  local max_page=$(( (total + per_page - 1) / per_page ))

  while true; do
    codex_ascii_banner
    local start=$(( (page - 1) * per_page ))
    local end=$(( start + per_page - 1 ))
    [ "$end" -ge "$total" ] && end=$(( total - 1 ))

    echo ""
    echo -e " ${Y}Colors $((start + 1))-$((end + 1))/${total} ${C}[Page ${page}/${max_page}]${RST}"
    echo -e " ${D}------------------------------------------${RST}"

    for ((i=start; i<=end; i++)); do
      IFS='|' read -r n1 b1 _ _ <<< "${THEMES[$i]}"
      printf " ${W}%3d)${RST} " "$((i + 1))"
      swatch "$b1"
      printf " %-18s ${C}%-7s${RST}\n" "$n1" "$b1"
    done

    echo -e " ${D}------------------------------------------${RST}"
    echo -e " ${G}[1-150]${RST} Set  ${Y}[N]${RST} Next  ${Y}[P]${RST} Prev  ${M}[R]${RST} Rand"
    echo -e " ${B}[H]${RST} HEX  ${C}[0]${RST} Back"
    echo ""
    read -rp "$(echo -e " $(in_script_prompt)")" choice

    case "${choice,,}" in
      n) page=$(( page < max_page ? page + 1 : 1 )) ;;
      p) page=$(( page > 1 ? page - 1 : max_page )) ;;
      r)
        apply_theme "$(( RANDOM % total ))"
        read -rp " Press Enter..."
        ;;
      h)
        read -rp " Enter HEX (#FF0000): " hex
        hex="${hex#\#}"
        if [[ "$hex" =~ ^[0-9A-Fa-f]{6}$ ]]; then
          futuristic_loader "Applying #${hex^^}..."
          cat > "$COLORS_FILE" <<EOL
# Custom HEX Theme
background=#${hex^^}
foreground=#FFFFFF
cursor=#FACC15
EOL
          termux-reload-settings 2>/dev/null || true
          echo -e " ${G}[OK]${RST} ${Y}#${hex^^}${RST} $(swatch "#${hex^^}")"
        else
          echo -e " ${R}[ERR]${RST} Invalid HEX."
        fi
        read -rp " Press Enter..."
        ;;
      0|b|back) return ;;
      *)
        if [[ "$choice" =~ ^[0-9]+$ ]] && [ "$choice" -ge 1 ] && [ "$choice" -le "$total" ]; then
          apply_theme $((choice - 1))
        else
          echo -e " ${R}[ERR]${RST} Invalid option."
        fi
        read -rp " Press Enter..."
        ;;
    esac
  done
}

stylish_font_menu() {
  local page=1
  local per_page=20
  local total=${#FONTS[@]}
  local max_page=$(( (total + per_page - 1) / per_page ))

  while true; do
    codex_ascii_banner
    local start=$(( (page - 1) * per_page ))
    local end=$(( start + per_page - 1 ))
    [ "$end" -ge "$total" ] && end=$(( total - 1 ))

    echo ""
    echo -e " ${Y}Fonts $((start + 1))-$((end + 1))/${total} ${C}[Page ${page}/${max_page}]${RST}"
    echo -e " ${D}------------------------------------------${RST}"

    for ((i=start; i<=end; i++)); do
      IFS='|' read -r fname _ <<< "${FONTS[$i]}"
      safe_name="${fname// /_}"
      safe_name="${safe_name//[^A-Za-z0-9_]/}"
      cached="$FONTS_DIR/${safe_name}.ttf"
      status="${D}[DL]${RST}"
      [ -f "$cached" ] && status="${G}[SAVED]${RST}"
      printf " ${W}%3d)${RST} %-22s %b\n" "$((i + 1))" "$fname" "$status"
    done

    echo -e " ${D}------------------------------------------${RST}"
    echo -e " ${G}[1-${total}]${RST} Set  ${Y}[N]${RST} Next  ${Y}[P]${RST} Prev  ${B}[L]${RST} Local"
    echo -e " ${M}[D]${RST} Default  ${C}[0]${RST} Back"
    echo ""
    read -rp "$(echo -e " $(in_script_prompt)")" choice

    case "${choice,,}" in
      n) page=$(( page < max_page ? page + 1 : 1 )) ;;
      p) page=$(( page > 1 ? page - 1 : max_page )) ;;
      l)
        read -rp " Enter path to .ttf file: " lpath
        if [ -f "$lpath" ]; then
          apply_font_file "$lpath" "$(basename "$lpath")"
        else
          echo -e " ${R}[ERR]${RST} File not found."
        fi
        read -rp " Press Enter..."
        ;;
      d)
        rm -f "$FONT_FILE"
        termux-reload-settings 2>/dev/null || true
        echo -e " ${G}[OK]${RST} Restored default Termux font."
        read -rp " Press Enter..."
        ;;
      0|b|back) return ;;
      *)
        if [[ "$choice" =~ ^[0-9]+$ ]] && [ "$choice" -ge 1 ] && [ "$choice" -le "$total" ]; then
          local idx=$((choice - 1))
          IFS='|' read -r fname furl <<< "${FONTS[$idx]}"
          safe_name="${fname// /_}"
          safe_name="${safe_name//[^A-Za-z0-9_]/}"
          cached="$FONTS_DIR/${safe_name}.ttf"
          if [ ! -f "$cached" ]; then
            if command -v curl >/dev/null 2>&1; then
              futuristic_loader "Downloading ${fname}..."
              curl -fsSL "$furl" -o "$cached" || rm -f "$cached"
            else
              echo -e " ${R}[ERR]${RST} curl not installed. Run: pkg install curl"
              read -rp " Press Enter..."
              continue
            fi
          fi
          if [ -f "$cached" ]; then
            apply_font_file "$cached" "$fname"
          else
            echo -e " ${R}[ERR]${RST} Failed to download ${fname}."
          fi
        else
          echo -e " ${R}[ERR]${RST} Invalid option."
        fi
        read -rp " Press Enter..."
        ;;
    esac
  done
}

# --- Strictly Isolated Banner & Shell Functions ---
is_startup_call() {
    local arg
    for arg in "$@"; do
        if [ "$arg" = "--startup" ]; then
            return 0
        fi
    done
    return 1
}

ensure_banner_script_installed() {
    local src_script
    src_script="$(realpath "$0" 2>/dev/null || echo "$0")"
    if [ -f "$src_script" ] && [ "$src_script" != "$BANNER_PATH" ]; then
        cp -f "$src_script" "$BANNER_PATH"
    fi
    chmod +x "$BANNER_PATH" 2>/dev/null
}

clean_banner_only_from_bashrc() {
    if [ -f "$HOME/.bashrc" ]; then
        sed -i "/$MARKER_BANNER_START/,/$MARKER_BANNER_END/d" "$HOME/.bashrc"
        sed -i "/$LEGACY_MARKER_START/,/$LEGACY_MARKER_END/d" "$HOME/.bashrc"
    fi
}

clean_shell_only_from_bashrc() {
    if [ -f "$HOME/.bashrc" ]; then
        sed -i "/$MARKER_SHELL_START/,/$MARKER_SHELL_END/d" "$HOME/.bashrc"
        sed -i "/$LEGACY_MARKER_START/,/$LEGACY_MARKER_END/d" "$HOME/.bashrc"
    fi
}

# Sets ONLY the banner block in ~/.bashrc without touching PS1 or shell prompt
set_banner_only() {
    printf "\n${YELLOW}  --- Select a Banner (1 - 11) ---${NC}\n"
    printf "${CYAN}   [1] Banner 1 (Default)    [7] Banner 7${NC}\n"
    printf "${CYAN}   [2] Banner 2              [8] Banner 8${NC}\n"
    printf "${CYAN}   [3] Banner 3              [9] Banner 9${NC}\n"
    printf "${CYAN}   [4] Banner 4             [10] Banner 10${NC}\n"
    printf "${CYAN}   [5] Banner 5             [11] Banner 11${NC}\n"
    printf "${CYAN}   [6] Banner 6${NC}\n"
    printf "${YELLOW}  Choose banner (1-11, default 1): ${NC}"
    read -r banner_choice
    case "$banner_choice" in
        1|2|3|4|5|6|7|8|9|10|11) selected_banner="$banner_choice" ;;
        *) selected_banner="1" ;;
    esac

    print_banner_by_id "$selected_banner"
    printf "${YELLOW}  Save ONLY Banner %s? (y/n): ${NC}" "$selected_banner"
    read -r confirm_b
    case "$confirm_b" in
        y|Y)
            ensure_banner_script_installed
            printf "%s\n" "$selected_banner" > "$ACTIVE_BANNER_FILE"
            printf "1\n" > "$BANNER_ENABLED_FILE"
            touch "$HOME/.bashrc"
            clean_banner_only_from_bashrc

            cat << EOF >> "$HOME/.bashrc"

$MARKER_BANNER_START
if [ -f "$BANNER_PATH" ] && [ -f "$BANNER_ENABLED_FILE" ]; then
    bash "$BANNER_PATH" --startup
fi
$MARKER_BANNER_END
EOF
            printf "${GREEN}  [✓] Only Banner %s set! Shell prompt was NOT changed.${NC}\n\n" "$selected_banner"
            cd "$HOME" || exit 0
            exec bash -l
            ;;
        *)
            printf "${RED}  [!] Banner setup cancelled. Nothing changed.${NC}\n\n"
            exit 0
            ;;
    esac
}

# Sets ONLY the custom shell prompt block in ~/.bashrc without touching banner
set_custom_shell_prompt() {
    printf "\n${YELLOW}  --- Set Custom Shell Prompt ---${NC}\n"
    printf "${CYAN}  Enter username for 'user㉿codexbd' (leave blank for 'user'): ${NC}"
    read -r custom_user
    [ -z "$custom_user" ] && custom_user="user"

    printf "${YELLOW}  Save ONLY custom shell prompt '%s㉿codexbd'? (y/n): ${NC}" "$custom_user"
    read -r confirm_s
    case "$confirm_s" in
        y|Y)
            ensure_banner_script_installed
            touch "$HOME/.bashrc"
            clean_shell_only_from_bashrc

            cat << EOF >> "$HOME/.bashrc"

$MARKER_SHELL_START
export PS1="\[\033[1;34m\]┌──(\[\033[1;31m\]${custom_user}\[\033[1;32m\]㉿\[\033[1;36m\]codexbd\[\033[1;34m\])-[\[\033[1;33m\]\A\[\033[1;34m\]]-[\[\033[1;37m\]\w\[\033[1;34m\]]\n\[\033[1;34m\]└─\[\033[1;31m\]# \[\033[0m\]"
$MARKER_SHELL_END
EOF
            printf "${GREEN}  [✓] Only shell prompt '%s㉿codexbd' set! Banner was NOT changed.${NC}\n\n" "$custom_user"
            cd "$HOME" || exit 0
            exec bash -l
            ;;
        *)
            printf "${RED}  [!] Shell prompt setup cancelled. Nothing changed.${NC}\n\n"
            exit 0
            ;;
    esac
}

remove_all_customizations() {
    printf "\n${RED}  ============================================================${NC}\n"
    printf "${RED}  Remove Banner, Shell Prompt, Colors & Font? (y/n): ${NC}"
    read -r confirm_all
    case "$confirm_all" in
        y|Y)
            clean_banner_only_from_bashrc
            clean_shell_only_from_bashrc
            rm -f "$ACTIVE_BANNER_FILE" "$BANNER_ENABLED_FILE" "$COLORS_FILE" "$FONT_FILE" "$HOME/.hushlogin"
            unset PROMPT_COMMAND
            export PS1='\033[1;32m\u@\h\033[0m:\033[1;34m\w\033[0m\$ '
            termux-reload-settings 2>/dev/null || true
            printf "${GREEN}  [✓] Removed: Banner, Shell Prompt, Colors & Font!${NC}\n\n"
            cd "$HOME" || exit 0
            exec bash -l
            ;;
        *)
            printf "${YELLOW}  [!] Remove All cancelled.${NC}\n\n"
            ;;
    esac
}

if is_startup_call "$@"; then
    if [ ! -f "$BANNER_ENABLED_FILE" ]; then
        exit 0
    fi
    saved_id="1"
    if [ -f "$ACTIVE_BANNER_FILE" ]; then
        saved_id="$(tr -d '[:space:]' < "$ACTIVE_BANNER_FILE" 2>/dev/null)"
    fi
    case "$saved_id" in
        1|2|3|4|5|6|7|8|9|10|11) ;;
        *) saved_id="1" ;;
    esac
    print_banner_by_id "$saved_id"
    exit 0
fi

print_banner_by_id "1"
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

printf "${CYAN}   [1] Banner            ${GRAY}--> ${WHITE}11 ASCII Banners${NC}\n"
printf "${GREEN}   [2] Shell Prompt      ${GRAY}--> ${WHITE}Custom user㉿codexbd${NC}\n"
printf "${BLUE}   [3] Background Color  ${GRAY}--> ${WHITE}150 Themes + HEX${NC}\n"
printf "${PURPLE}   [4] Font              ${GRAY}--> ${WHITE}105 Fonts + Local TTF${NC}\n"
printf "${RED}   [5] Remove All        ${GRAY}--> ${WHITE}Banner, Shell, Color & Font${NC}\n"
printf "${GRAY}   [0] Exit              ${GRAY}--> ${WHITE}Close Menu${NC}\n"
echo ""
printf "${YELLOW}  Select an option [1-5 / 0]: ${NC}"
read -r menu_opt

case "$menu_opt" in
    1) set_banner_only ;;
    2) set_custom_shell_prompt ;;
    3) background_color_menu ;;
    4) stylish_font_menu ;;
    5) remove_all_customizations ;;
    0)
        printf "${GRAY}  [!] Exiting...${NC}\n\n"
        exit 0
        ;;
    *)
        printf "${YELLOW}  [!] Invalid option! Choose 1-5 or 0.${NC}\n\n"
        exit 1
        ;;
esac
