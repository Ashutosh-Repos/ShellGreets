#!/bin/bash
set -e

TARGET="$HOME/.coder-greet.zsh"
ZSHRC="$HOME/.zshrc"
SOURCE_FILE="$(pwd)/greet.zsh"

echo -e "\033[1;36m🚀 Installing Coder Greet...\033[0m"

# 🧠 Detect if user's shell is Zsh
if [[ "$(basename "$SHELL")" != "zsh" ]]; then
  echo "⚠️  Zsh not detected! Your current shell is: $(basename "$SHELL")"
  echo "💡  Coder Greet works best with Zsh."
  echo "👉  To switch: chsh -s $(which zsh)"
  echo ""
fi

# Check if greet.zsh exists
if [[ ! -f "$SOURCE_FILE" ]]; then
  echo -e "\033[0;31m❌ Error: greet.zsh not found in current directory.\033[0m"
  echo "Make sure you're running install.sh from the project root."
  exit 1
fi

# Copy main file
cp "$SOURCE_FILE" "$TARGET"

# Verify copy worked
if [[ ! -s "$TARGET" ]]; then
  echo -e "\033[0;31m❌ Error: Failed to copy greet.zsh (file is empty).\033[0m"
  exit 1
fi

# Add source line if not already there
if ! grep -q "source ~/.coder-greet.zsh" "$ZSHRC"; then
  {
    echo ""
    echo "# Added by Coder Greet"
    echo "source ~/.coder-greet.zsh"
  } >> "$ZSHRC"
  echo -e "\033[0;32m✅ Added Coder Greet to .zshrc\033[0m"
else
  echo -e "\033[0;33mℹ️  Already added to .zshrc\033[0m"
fi

echo -e "\033[1;32m✨ Installation complete!\033[0m"
echo -e "\033[1;34m💡 Run: source ~/.zshrc  (or open a new terminal)\033[0m"
