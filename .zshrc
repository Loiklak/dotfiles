# Portable config only. Anything tied to one machine (PATH, SDKs, tools, secrets)
# goes in ~/.zshrc.local, sourced at the end and not versioned.

# Powerlevel10k instant prompt. Keep at the top: anything that needs console
# input (password prompts, [y/n] confirmations) must go above this block.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# --- oh-my-zsh ---
export ZSH=$HOME/.oh-my-zsh
ZSH_THEME="powerlevel10k/powerlevel10k"

# No `fzf` plugin: ~/.fzf.zsh (below) already does the same, faster.
plugins=(git zsh-autosuggestions zsh-syntax-highlighting alias-tips z colored-man-pages vi-mode)

# vi-mode: faster Esc -> normal-mode switch (default is 0.4s)
export KEYTIMEOUT=1

# Startup perf: no update check, update by hand with `omz update`.
zstyle ':omz:update' mode disabled

# Startup perf: skip the completion security audit and freshness check.
# Trade-off: newly installed completions need `rm ~/.zcompdump*` and a new shell.
ZSH_DISABLE_COMPFIX=true
compinit() {
  unfunction compinit
  autoload -Uz compinit
  compinit -C -d "${ZSH_COMPDUMP:-$HOME/.zcompdump}"
}

source $ZSH/oh-my-zsh.sh

# --- Preferences ---
export EDITOR='nvim'
alias git='LANG=en_US.UTF-8 git'

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# --- Machine-specific config and secrets (not versioned) ---
if [ -f ~/.zshrc.local ]; then source ~/.zshrc.local; fi
