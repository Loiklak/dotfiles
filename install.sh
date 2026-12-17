#!/usr/bin/env bash
# Sets up these dotfiles on macOS or Linux. Safe to re-run: what is already in
# place is left alone, and any existing file is backed up before being replaced.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

# Paths relative to both this repo and $HOME
LINKS=(.zshrc .gitconfig .vimrc .config/nvim)

# --- 1. Required tools (reported, never installed) ---
missing=()
for tool in git curl zsh nvim fzf vim tmux; do
  command -v "$tool" >/dev/null 2>&1 || missing+=("$tool")
done
if [ ${#missing[@]} -gt 0 ]; then
  echo "! missing, install with your package manager: ${missing[*]}"
fi
for tool in git curl; do
  command -v "$tool" >/dev/null 2>&1 || { echo "! $tool is required, stopping"; exit 1; }
done

# --- 2. Frameworks and plugins ---
clone() { # url destination
  if [ -e "$2" ]; then
    echo "= $2"
  else
    echo "+ $2"
    git clone --quiet --depth=1 "$1" "$2"
  fi
}

OMZ="$HOME/.oh-my-zsh"
clone https://github.com/ohmyzsh/ohmyzsh.git "$OMZ"
clone https://github.com/zsh-users/zsh-autosuggestions.git "$OMZ/custom/plugins/zsh-autosuggestions"
clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$OMZ/custom/plugins/zsh-syntax-highlighting"
clone https://github.com/djui/alias-tips.git "$OMZ/custom/plugins/alias-tips"
clone https://github.com/romkatv/powerlevel10k.git "$OMZ/custom/themes/powerlevel10k"
clone https://github.com/gpakosz/.tmux.git "$HOME/.tmux"

VIM_PLUG="$HOME/.vim/autoload/plug.vim"
if [ ! -e "$VIM_PLUG" ]; then
  echo "+ $VIM_PLUG"
  curl -fsSLo "$VIM_PLUG" --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
fi

# --- 3. Symlinks ---
link() { # source destination
  if [ "$2" -ef "$1" ]; then
    echo "= $2"
    return
  fi
  if [ -e "$2" ] || [ -L "$2" ]; then
    local saved="$BACKUP/${2#"$HOME"/}"
    mkdir -p "$(dirname "$saved")"
    chmod 700 "$BACKUP"
    mv "$2" "$saved"
    echo "~ $2 backed up to $saved"
  fi
  mkdir -p "$(dirname "$2")"
  ln -s "$1" "$2"
  echo "+ $2"
}

for path in "${LINKS[@]}"; do
  link "$DOTFILES/$path" "$HOME/$path"
done
link "$HOME/.tmux/.tmux.conf" "$HOME/.tmux.conf"

# --- 4. Local files (never overwritten) ---
[ -e "$HOME/.tmux.conf.local" ] || cp "$HOME/.tmux/.tmux.conf.local" "$HOME/.tmux.conf.local"

if [ ! -e "$HOME/.zshrc.local" ]; then
  (umask 077 && echo "# Machine-specific config and secrets. Not versioned." > "$HOME/.zshrc.local")
  echo "+ $HOME/.zshrc.local"
fi

# --- 5. What is left to do by hand ---
echo
echo "Done. Open a new terminal, then:"
case "${SHELL:-}" in
  */zsh) ;;
  *) echo '- make zsh your default shell: chsh -s "$(command -v zsh)"' ;;
esac
[ -e "$HOME/.p10k.zsh" ] || echo "- set up the prompt: p10k configure"
[ -e "$HOME/.fzf.zsh" ] || echo "- enable the fzf shortcuts: see the readme"
[ -d "$HOME/.vim/plugged" ] || echo "- install the vim plugins: vim +PlugInstall +qa"
