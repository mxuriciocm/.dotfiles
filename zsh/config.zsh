setopt PROMPT_SUBST
autoload -Uz vcs_info

# Git
zstyle ':vcs_info:git:*' formats '%b'
zstyle ':vcs_info:*' enable git

# Colores
local BLUE='%F{cyan}'
local WHITE='%F{white}'
local RESET='%f'
local SOFT_CYAN='%F{#66cccc}'
local GRAY='%F{242}'
local DIM='%F{245}'

# Package manager (detect from lock files)
_mx_pkg() {
  [[ -f "pnpm-lock.yaml" ]] && echo "pnpm" && return
  [[ -f "yarn.lock" ]] && echo "yarn" && return
  [[ -f "bun.lockb" || -f "bun.lock" ]] && echo "bun" && return
  [[ -f "package-lock.json" ]] && echo "npm" && return
}

# Node version
_mx_node() {
  command -v node &>/dev/null && echo "v$(node -v 2>/dev/null | sed 's/v//')"
}

# Toolchain info for prompt
_mx_tools() {
  local node=$(_mx_node)
  local pkg=$(_mx_pkg)
  local out=""

  [[ -n "$node" ]] && out="${out}${DIM}${node}${RESET}"
  [[ -n "$node" && -n "$pkg" ]] && out="${out}${DIM} | ${RESET}"
  [[ -n "$pkg" ]] && out="${out}${DIM}${pkg}${RESET}"

  [[ -n "$out" ]] && echo " ${out}"
}

precmd() { vcs_info }

# Prompt:
# Línea 1: {mx} ~/ruta (branch) vX.Y.Z | pkg
# Línea 2: input
PROMPT=$'${BLUE}{${WHITE}mx${BLUE}}${RESET} ${SOFT_CYAN}%~${RESET}${vcs_info_msg_0_:+ ${GRAY}(${vcs_info_msg_0_})${RESET}}$(_mx_tools)\n'
