HISTFILE="$HOME/.histfile"
HISTSIZE=1000
SAVEHIST=1000
unsetopt beep
bindkey -v

export PATH="$PATH:$HOME/.local/bin"
zstyle :compinstall filename "$HOME/.zshrc"

autoload -Uz compinit
compinit

source "${ZDOTDIR:-$HOME}/.antidote/antidote.zsh"
antidote load

alias vim="nvim"

eval "$(oh-my-posh init zsh --config "$HOME/.config/posh/catppuccin_macchiato.omp.json")"

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

command -v fastfetch >/dev/null 2>&1 && fastfetch
