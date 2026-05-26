#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> Installing zsh..."
if command -v apt-get &>/dev/null; then
    sudo apt-get update && sudo apt-get install -y zsh git curl
elif command -v dnf &>/dev/null; then
    sudo dnf install -y zsh git curl
elif command -v yum &>/dev/null; then
    sudo yum install -y zsh git curl
elif command -v pacman &>/dev/null; then
    sudo pacman -S --noconfirm zsh git curl
else
    echo "Unsupported package manager. Install zsh, git, curl manually."
    exit 1
fi

echo "==> Installing Oh My Zsh..."
if [ -d "$HOME/.oh-my-zsh" ]; then
    echo "    Oh My Zsh already installed, skipping."
else
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

echo "==> Installing Powerlevel10k..."
P10K_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
if [ -d "$P10K_DIR" ]; then
    echo "    Powerlevel10k already installed, skipping."
else
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$P10K_DIR"
fi

echo "==> Installing zsh-autosuggestions..."
ZAS_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
if [ -d "$ZAS_DIR" ]; then
    echo "    zsh-autosuggestions already installed, skipping."
else
    git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions.git "$ZAS_DIR"
fi

echo "==> Copying .zshrc and .p10k.zsh..."
cp "$SCRIPT_DIR/.zshrc" "$HOME/.zshrc"
cp "$SCRIPT_DIR/.p10k.zsh" "$HOME/.p10k.zsh"

echo "==> Setting zsh as default shell..."
if [ "$SHELL" != "$(which zsh)" ]; then
    chsh -s "$(which zsh)"
fi

echo ""
echo "Done! Log out and back in (or run 'zsh') to use your new shell."
