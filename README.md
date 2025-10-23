# 🌙 Coder Greet — A Smart, Motivational Terminal Greeting for Developers

> A beautifully animated, developer-focused Zsh greeting that inspires, educates, and energizes you —  
> every time you open your terminal. ⚡

---

## 🎥 Preview

🎬 **See ShellGreets in action** — watch the smooth boot animation, motivational quotes, and developer energy come alive in your terminal.  
_(Recorded with [Asciinema](https://asciinema.org))_

[![asciicast](https://asciinema.org/a/BsM7EyYjc5pOCnscR8mrZRwLi.svg)](https://asciinema.org/a/BsM7EyYjc5pOCnscR8mrZRwLi)


---

## 🚀 Features

- 🕒 **Smart Time-Based Greetings** — Morning, afternoon, evening, and late-night messages that adapt to your schedule (and remind you to rest after 2 AM 😴).  
- 💬 **Motivational Quotes & Pro Tips** — Get random programming wisdom and quick dev tips (Git, VS Code, CLI tricks).  
- 📊 **Dynamic Day Progress Bar** — Tracks your day from **4 AM → 2 AM**, showing overtime in red 🔥.  
- 🚀 **Boot Animation** — A clean “Booting Developer Console…” sequence to make your terminal feel alive.  
- 🧭 **Cross-Platform Support** — Works seamlessly on **macOS** 🍎 and **Linux** 🐧 with automatic light/dark detection.

---

## ⚙️ Requirements

| Requirement | Minimum | Purpose |
|--------------|----------|----------|
| **Zsh** | ≥ 5.0 | Uses Zsh-only syntax (`print -P`, `%F{color}`, arrays etc.) |
| **UTF-8 Terminal** | — | Required for emojis & symbols |
| **Font** | JetBrains Mono / Nerd Fonts / Fira Code | Ensures clean rendering |

> ⚠️ **Important:**  
> Coder Greet is built **exclusively for Zsh**. It will **not** work in Bash, Fish, or sh.  
>  
> 🧠 Check your current shell:
> ```bash
> echo $SHELL
> ```
> ✅ `/bin/zsh` → supported  
> ❌ `/bin/bash` → switch with:
> ```bash
> sudo apt install zsh -y
> chsh -s $(which zsh)
> ```

---

## 🧩 Compatibility

| Platform | Status | Notes |
|-----------|--------|-------|
| **macOS (Intel / M-series)** | ✅ | Full support + Light/Dark detection |
| **Linux (Ubuntu / Debian / Fedora / Arch)** | ✅ | Tested with Zsh ≥ 5.0 |
| **WSL 2 (Windows)** | ⚠️ | Works if Zsh + UTF-8 fonts installed |
| **Bash / Fish / sh** | ❌ | Not supported |
| **Alpine / BusyBox** | ⚠️ | Works if Zsh + Unicode fonts available |

💡 **Recommended:** JetBrains Mono Nerd Font or Cascadia Code PL.

---

## 📦 Installation

```bash
git clone https://github.com/<your-username>/coder-greet.git
cd coder-greet
chmod +x install.sh uninstall.sh
./install.sh
