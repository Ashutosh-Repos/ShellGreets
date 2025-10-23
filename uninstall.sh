#!/bin/bash
set -e

echo -e "\033[1;33m🧹 Uninstalling Coder Greet...\033[0m"

# Remove greet file
if [[ -f "$HOME/.coder-greet.zsh" ]]; then
  rm -f "$HOME/.coder-greet.zsh"
  echo -e "\033[0;32m✔ Removed ~/.coder-greet.zsh\033[0m"
else
  echo -e "\033[0;33m⚠️  No greet file found.\033[0m"
fi

# Remove from .zshrc
if grep -q "source ~/.coder-greet.zsh" "$HOME/.zshrc"; then
  sed -i.bak '/# Added by Coder Greet/d' "$HOME/.zshrc"
  sed -i.bak '/source ~\/.coder-greet.zsh/d' "$HOME/.zshrc"
  echo -e "\033[0;32m✔ Removed lines from .zshrc (backup saved as .zshrc.bak)\033[0m"
else
  echo -e "\033[0;33mℹ️  Nothing to clean from .zshrc\033[0m"
fi

echo -e "\033[1;32m✅ Coder Greet fully uninstalled.\033[0m"
