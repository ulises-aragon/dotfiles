HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
unsetopt beep
bindkey -v

export PATH=$PATH:/home/ulisesaragon/.local/bin
zstyle :compinstall filename '/home/ulisesaragon/.zshrc'

autoload -Uz compinit
compinit

source "${ZDOTDIR:-$HOME}/.antidote/antidote.zsh"
antidote load

alias vim="nvim"

eval "$(oh-my-posh init zsh --config ~/.config/posh/catppuccin_macchiato.omp.json)"
