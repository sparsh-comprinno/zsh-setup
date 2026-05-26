# Zsh Setup Automation

One-command setup for my terminal environment: **Zsh + Oh My Zsh + Powerlevel10k + zsh-autosuggestions**.

## What Gets Installed

- [Zsh](https://www.zsh.org/) — shell
- [Oh My Zsh](https://ohmyz.sh/) — zsh framework
- [Powerlevel10k](https://github.com/romkatv/powerlevel10k) — theme
- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) — plugin

Pre-configured `.zshrc` and `.p10k.zsh` are included, so no manual `p10k configure` is needed.

## Usage

```bash
git clone <this-repo> ~/zsh-setup
cd ~/zsh-setup
./setup.sh
```

Then log out and back in, or run `zsh`.

## Supported Distros

Any Linux distro using one of: `apt`, `dnf`, `yum`, or `pacman`.

## Files

| File | Purpose |
|------|---------|
| `setup.sh` | Bootstrap script |
| `.zshrc` | Zsh configuration |
| `.p10k.zsh` | Powerlevel10k prompt configuration |
