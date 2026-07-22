setopt PROMPT_SUBST
autoload -Uz vcs_info

# Git
zstyle ':vcs_info:git:*' formats '%b'
zstyle ':vcs_info:*' enable git

precmd() {
  vcs_info

  NODE_INFO=""
  if [[ -f package.json ]]; then
    command -v node &>/dev/null && NODE_INFO=" %F{242}v$(node -v 2>/dev/null | sed 's/^v//')%f"
    if [[ -f pnpm-lock.yaml ]]; then
      NODE_INFO+=" %F{242}pnpm $(pnpm -v 2>/dev/null)%f"
    elif [[ -f yarn.lock ]]; then
      NODE_INFO+=" %F{242}yarn $(yarn -v 2>/dev/null)%f"
    elif [[ -f bun.lockb || -f bun.lock ]]; then
      NODE_INFO+=" %F{242}bun $(bun -v 2>/dev/null)%f"
    elif [[ -f package-lock.json ]]; then
      NODE_INFO+=" %F{242}npm $(npm -v 2>/dev/null)%f"
    fi
  fi
}

# Colores
local BLUE='%F{cyan}'
local WHITE='%F{white}'
local RESET='%f'
local SOFT_CYAN='%F{#66cccc}'
local GRAY='%F{242}'

# Prompt:
PROMPT='${BLUE}{${WHITE}mx${BLUE}}${RESET} ${SOFT_CYAN}%~${RESET}${vcs_info_msg_0_:+ ${GRAY}(${vcs_info_msg_0_})${RESET}}${NODE_INFO}
'
