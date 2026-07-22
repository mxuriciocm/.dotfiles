setopt PROMPT_SUBST
autoload -Uz vcs_info

# Git
zstyle ':vcs_info:git:*' formats '%b'
zstyle ':vcs_info:*' enable git

# Colors
local BLUE='%F{cyan}'
local WHITE='%F{white}'
local RESET='%f'
local SOFT_CYAN='%F{#66cccc}'
local GRAY='%F{242}'
local DIM='%F{245}'

# Detect package manager from lock files
_mx_pkg_manager() {
  if [[ -f "pnpm-lock.yaml" ]]; then
    echo "pnpm"
  elif [[ -f "yarn.lock" ]]; then
    echo "yarn"
  elif [[ -f "bun.lockb" ]] || [[ -f "bun.lock" ]]; then
    echo "bun"
  elif [[ -f "package-lock.json" ]]; then
    echo "npm"
  elif [[ -f "go.mod" ]]; then
    echo "go"
  elif [[ -f "pom.xml" ]]; then
    echo "maven"
  fi
}

# Node.js version from nvm
_mx_node_version() {
  if command -v node &>/dev/null; then
    echo "v$(node -v 2>/dev/null | sed 's/v//')"
  fi
}

# Update Git info before each prompt
precmd() {
  vcs_info
}

# Prompt info (evaluated dynamically)
_mx_info() {
  local info=""
  local node_ver=$(_mx_node_version)
  local pkg=$(_mx_pkg_manager)

  [[ -n "$node_ver" ]] && info="${info}${DIM}${node_ver}${RESET}"
  [[ -n "$node_ver" && -n "$pkg" ]] && info="${info} ${DIM}|${RESET} "
  [[ -n "$pkg" ]] && info="${info}${DIM}${pkg}${RESET}"

  echo "$info"
}

# Prompt:
# Línea 1: {mx} ~/ruta (branch) [vX.Y.Z | pkg]
# Línea 2: input
PROMPT=$'${BLUE}{${WHITE}mx${BLUE}}${RESET} ${SOFT_CYAN}%~${RESET}${vcs_info_msg_0_:+ ${GRAY}(${vcs_info_msg_0_})${RESET}} $(_mx_info)\n'
