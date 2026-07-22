# Aliases
alias dev="cd ~/Developer"
alias dots="cd ~/.dotfiles"

# Backoffice
alias bo="cd ~/Developer/backoffice/backoffice-pos"
alias bobe="cd ~/Developer/backoffice/backend-backoffice"

# Config files
alias zshrc="nvim ~/.zshrc"
alias ghostty="nvim ~/.dotfiles/ghostty/config"
alias aliases="nvim ~/.dotfiles/zsh/aliases.zsh"

# Modern CLI replacements
alias ls="eza --group-directories-first"
alias ll="eza --group-directories-first -la"
alias lt="eza --tree --level=2"
alias cat="bat --paging=never"
alias find="fd"

# fzf
source "$(brew --prefix)/opt/fzf/shell/key-bindings.zsh"
source "$(brew --prefix)/opt/fzf/shell/completion.zsh"
