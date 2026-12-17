# If you come from bash you might have to change your $PATH.
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

plugins=(
    git
    fzf
    sudo
    zsh-autosuggestions
    zsh-syntax-highlighting
    history-substring-search
)

source $ZSH/oh-my-zsh.sh

# Up/Down arrow substring history search (normal + application cursor modes)
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey '^[OA' history-substring-search-up
bindkey '^[OB' history-substring-search-down
[[ -n "${terminfo[kcuu1]}" ]] && bindkey "$terminfo[kcuu1]" history-substring-search-up
[[ -n "${terminfo[kcud1]}" ]] && bindkey "$terminfo[kcud1]" history-substring-search-down

# Autosuggestions strategy
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# User configuration
export EDITOR='nvim'
export VISUAL='nvim'

# Unified & Deduped PATH
typeset -U path
export PATH="$HOME/.local/bin:$HOME/.npm-global/bin:$HOME/.opencode/bin:$HOME/.cargo/bin:$PATH"

# Aliases
alias v="nvim"
alias nano="nvim"
alias g="git"
alias backup="git-master-backup"
alias backup-gui="git-master-backup-gui"
alias c="clear"
alias ll="ls -lah"
alias atm="~/projects/java-project/run.sh"
alias dbms="~/projects/start-dbms.sh"
alias se="~/projects/start-se.sh"
alias obs-theme="obsidian-theme-sync"
alias ff-theme="firefox-theme-sync"
alias sdc="~/.local/bin/sdc"
alias sddms="~/.local/bin/sddms"
alias sdbms="~/.local/bin/sddms"

# Kitty Kittens (Plugins)
if [[ "$TERM" == "xterm-kitty" ]] && command -v kitten &>/dev/null; then
    alias icat="kitten icat"
    alias kdiff="kitten diff"
    alias kssh="kitten ssh"
    alias hg="kitten hyperlinked-grep"
    alias kfiles="kitten choose-files"
    alias kedit="kitten edit-in-kitty"
fi

# Zoxide (smart directory jump)
if command -v zoxide &>/dev/null; then
    eval "$(zoxide init zsh)"
fi

# Starship Prompt (Theme-Adaptive)
if command -v starship &>/dev/null; then
    eval "$(starship init zsh)"
fi

export PATH="$HOME/Softwares/flutter/bin:$PATH"
