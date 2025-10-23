# --- 🌙 Smart & Motivational Greeting for Coders (Standalone Animated Edition) ---
[[ $- != *i* ]] && return

autoload -Uz colors && colors
typeset -a QUOTES
typeset -a TIPS

# 🧭 Detect OS
if [[ "$OSTYPE" == "darwin"* ]]; then
  PLATFORM_ICON="🍎"
  PLATFORM_NAME="macOS"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
  PLATFORM_ICON="🐧"
  PLATFORM_NAME="Linux"
else
  PLATFORM_ICON="💻"
  PLATFORM_NAME="Unix"
fi

# 🎨 Detect macOS appearance (Light / Dark Mode)
if [[ "$OSTYPE" == "darwin"* ]]; then
  THEME_MODE=$(defaults read -g AppleInterfaceStyle 2>/dev/null || echo "Light")
  MODE_COLOR=$([[ "$THEME_MODE" == "Dark" ]] && echo "blue" || echo "yellow")
else
  THEME_MODE="Default"
  MODE_COLOR="cyan"
fi

# 🧠 Boot-Up Animation (Zsh-safe)
function boot_animation() {
  local msg="🚀 Booting Developer Console..."
  # print message typing-style (zsh indexing is 1-based)
  for ((i=1; i<=${#msg}; i++)); do
    printf "%s" "${msg[$i]}"
    sleep 0.03
  done
  echo ""
  # animated progress steps (use print -Pn for colored inline output)
  for step in \
    "▱▱▱▱▱▱▱▱▱▱" \
    "▰▱▱▱▱▱▱▱▱▱" \
    "▰▰▱▱▱▱▱▱▱▱" \
    "▰▰▰▱▱▱▱▱▱▱" \
    "▰▰▰▰▰▱▱▱▱▱" \
    "▰▰▰▰▰▰▰▱▱▱" \
    "▰▰▰▰▰▰▰▰▰▱" \
    "▰▰▰▰▰▰▰▰▰▰"; do
    print -Pn "\r%F{cyan}$step%f"
    sleep 0.08
  done
  echo ""
  sleep 0.18
  print -P "%F{green}✔ Environment Ready.%f"
  echo ""
  sleep 0.25
}

boot_animation
echo ""   # little breathing space after animation

# 💬 Quotes
QUOTES=(
  "\"Talk is cheap. Show me the code.\" – Linus Torvalds"
  "\"Programs must be written for people to read, and only incidentally for machines to execute.\" – Harold Abelson"
  "\"First, solve the problem. Then, write the code.\" – John Johnson"
  "\"Code never lies, comments sometimes do.\" – Ron Jeffries"
  "\"Experience is the name everyone gives to their mistakes.\" – Oscar Wilde"
  "\"Good code is its own best documentation.\" – Steve McConnell"
  "\"Fix the cause, not the symptom.\" – Steve Maguire"
  "\"Before software can be reusable it first has to be usable.\" – Ralph Johnson"
  "\"Don’t write better error messages, write code that doesn’t need them.\""
  "\"Programs are meant to be read by humans and only incidentally for computers to execute.\" – Donald Knuth"
)
# Zsh arrays are 1-based; ensure index is 1..N
if (( ${#QUOTES[@]} > 0 )); then
  RANDOM_INDEX=$(( (RANDOM % ${#QUOTES[@]}) + 1 ))
  RANDOM_QUOTE=${QUOTES[$RANDOM_INDEX]}
else
  RANDOM_QUOTE=""
fi

# 💡 Pro Tips
TIPS=(
  "💡 Use 'git stash' to save uncommitted changes before switching branches."
  "⚡ VS Code: press ⌘ + D (or Ctrl + D) to select the next occurrence of a word."
  "🧠 Use '!!' to rerun your last command with sudo: 'sudo !!'"
  "🔍 'grep -r \"keyword\" .' searches recursively for text in files."
  "🐍 'python -m http.server' serves files instantly from a directory."
  "🚀 Commit often — small commits tell a better story and are easier to debug."
  "🧩 Create 'alias' in .zshrc to shorten repetitive commands."
  "📦 'npm ci' is faster and safer for clean installs in CI."
  "🪄 VS Code: 'Ctrl + Shift + P' opens the Command Palette."
  "🔁 'git log --oneline --graph' visualizes your branch beautifully."
  "🧹 'rm -rf node_modules && npm install' fixes many JS issues (use cautiously)."
  "🧭 Use 'cd -' to jump back to your last directory."
  "🧠 'htop' gives a colorful real-time process view."
  "🪶 Keep .env files private — always add them to .gitignore."
  "🧱 'console.table()' makes JS debugging beautiful."
  "🪄 Use 'history | grep <cmd>' to find old commands fast."
  "🔐 Generate SSH keys: 'ssh-keygen -t ed25519 -C \"you@example.com\"'."
  "🎯 Premature optimization is the root of all evil — write clearly first."
  "🧩 Lazy programmers automate repetitive tasks — it's efficiency."
  "🧘‍♂️ Take breaks — even CPUs cool down between cycles."
)
if (( ${#TIPS[@]} > 0 )); then
  RANDOM_TIP_INDEX=$(( (RANDOM % ${#TIPS[@]}) + 1 ))
  RANDOM_TIP=${TIPS[$RANDOM_TIP_INDEX]}
else
  RANDOM_TIP=""
fi

# 🧮 --- Day Progress Bar (4 AM → 2 AM custom window, minutes precision, overtime up to +20%) ---
# Definitions in minutes for precision
START_HOUR=4
END_HOUR=26   # 2 AM next day => 24 + 2 = 26
START_MIN=$(( START_HOUR * 60 ))
END_MIN=$(( END_HOUR * 60 ))

# current minutes since midnight
CUR_HOUR=$(date +%H)
CUR_MIN=$(date +%M)
CURRENT_MIN=$(( 10#$CUR_HOUR * 60 + 10#$CUR_MIN ))   # 10# ensures base10 for leading zeros

# normalize: times before START (i.e., 0..3:59) count as their minutes + 24*60
if (( CURRENT_MIN < START_MIN )); then
  CURRENT_MIN=$(( CURRENT_MIN + 24*60 ))
fi

TOTAL_WINDOW_MIN=$(( END_MIN - START_MIN ))
ELAPSED_MIN=$(( CURRENT_MIN - START_MIN ))

# percent through window (can exceed 100)
PERCENT=$(( ELAPSED_MIN * 100 / TOTAL_WINDOW_MIN ))
(( PERCENT < 0 )) && PERCENT=0
(( PERCENT > 120 )) && PERCENT=120   # cap visual overflow to 120%

# Build bars
MAIN_PERCENT=$(( PERCENT > 100 ? 100 : PERCENT ))
FILLED=$(( MAIN_PERCENT / 10 ))          # 10 blocks
EMPTY=$(( 10 - FILLED ))
OVERTIME_PERCENT=$(( PERCENT > 100 ? PERCENT - 100 : 0 ))
# Represent overtime as up to +20% (mapped to up to 10 extra half-blocks; we'll show up to 5 extra small blocks)
# Simpler mapping: OVERTIME_UNITS = OVERTIME_PERCENT / 2 (so 20% => 10 units)
OVERTIME_UNITS=$(( OVERTIME_PERCENT / 2 ))
BAR=""
for ((i=1; i<=FILLED; i++)); do BAR+="▰"; done
for ((i=1; i<=EMPTY; i++)); do BAR+="▱"; done

OVERTIME_BAR=""
for ((i=1; i<=OVERTIME_UNITS; i++)); do OVERTIME_BAR+="▰"; done

# decide bar color (normal vs red)
if (( PERCENT > 100 )); then
  BAR_COLOR="red"
else
  BAR_COLOR="cyan"
fi

# 🗓️ Info + Progress
print -P "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
print -P "%F{$MODE_COLOR}$PLATFORM_ICON  $PLATFORM_NAME%f %F{white}($THEME_MODE Mode)%f"
print -P "%F{white}🗓️  $(date '+%A, %d %B %Y')%f"
print -P "%F{white}🕒  $(date '+%I:%M %p')%f"
print -P "%F{white}📂  Current Dir: %~%f"

# print bar with main color and overtime in red (if any)
if (( PERCENT <= 100 )); then
  print -P "%F{$BAR_COLOR}⌛  $BAR%f  $PERCENT%% of your day completed.%f"
else
  # show main bar (red) and overtime extension (red as well, but separated)
  print -P "%F{red}🔥  $BAR%f%F{red}$OVERTIME_BAR%f  $PERCENT%% — You’re in overtime! Get some rest.%f"
fi
print -P ""

# 💬 Quote + Tip (always display)
print -P "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
print -P "%F{cyan}💬  ${RANDOM_QUOTE}%f"
print -P "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
# wrap multiline tip safely
print -P "%F{green}${RANDOM_TIP//\\n/$'\n'}%f"
print -P "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
print -P ""
