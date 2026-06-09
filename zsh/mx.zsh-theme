# =========================
# MX ZSH THEME
# =========================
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

# Prompt:
# Línea 1: {mx} ~ ruta (branch)
# Línea 2: input (sin símbolo)
PROMPT=$'${BLUE}{${WHITE}mx${BLUE}}${RESET} ${SOFT_CYAN}%~${RESET}${vcs_info_msg_0_:+ ${GRAY}(${vcs_info_msg_0_})${RESET}}\n'