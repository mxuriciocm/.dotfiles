setopt PROMPT_SUBST
autoload -Uz vcs_info

# Git
zstyle ':vcs_info:git:*' formats '%b'
zstyle ':vcs_info:*' enable git

precmd() {
  vcs_info
}

# Colores
local BLUE='%F{cyan}'
local WHITE='%F{white}'
local RESET='%f'
local SOFT_CYAN='%F{#66cccc}'
local GRAY='%F{242}'
local DIM='%F{245}'

# Prompt principal
PROMPT=$'${BLUE}{${WHITE}mx${BLUE}}${RESET} ${SOFT_CYAN}%~${RESET}${vcs_info_msg_0_:+ ${GRAY}(${vcs_info_msg_0_})${RESET}}\n'

# Info derecha: node version + package manager
precmd() {
  vcs_info

  # Package manager
  _pkg=""
  [[ -f "pnpm-lock.yaml" ]] && _pkg="pnpm"
  [[ -f "yarn.lock" ]] && _pkg="yarn"
  [[ -f "bun.lockb" || -f "bun.lock" ]] && _pkg="bun"
  [[ -f "package-lock.json" && -z "$_pkg" ]] && _pkg="npm"

  # Node version
  _node=""
  command -v node &>/dev/null && _node="v$(node -v 2>/dev/null | sed 's/v//')"

  # Build right prompt
  RPROMPT=""
  [[ -n "$_node" ]] && RPROMPT="${DIM}${_node}${RESET}"
  [[ -n "$_node" && -n "$_pkg" ]] && RPROMPT="${RPROMPT}${DIM} | ${RESET}"
  [[ -n "$_pkg" ]] && RPROMPT="${RPROMPT}${DIM}${_pkg}${RESET}"
}
