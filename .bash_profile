export PATH="$PATH:~/.bin"

export GOODIES_BASH_PATH=~/.bin/goodies-bash

alias pip='pip --require-virtualenv'

# Ruby ENV related
[[ -f "$HOME/.rbenv/bin/rbenv" ]] && export PATH="$HOME/.rbenv/bin:$PATH"
which rbenv >/dev/null 2>&1 && eval "$(rbenv init -)"

# Python ENV related
if [[ -d "$HOME/.pyenv" ]]; then
  export PYENV_ROOT="$HOME/.pyenv"
  export PATH="$PYENV_ROOT/bin:$PATH"
  command -v pyenv >/dev/null && eval $(pyenv init --path) && eval "$(pyenv init -)" && eval "$(pyenv virtualenv-init -)"
fi

if [[ $(which uv >/dev/null 2>&1) ]]; then
  eval "$(uv generate-shell-completion bash)"
fi
##################

# Node.js ENV related
if [[ $(which nodenv >/dev/null 2>&1) ]]; then
  export PATH="$HOME/.nodenv/bin:$PATH"
  eval "$(nodenv init -)"
fi

# NVM setup
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


source "${GOODIES_BASH_PATH}/.bash_completion_extra"
source "${GOODIES_BASH_PATH}/.bash_aliases"

# Prompt related
source "${GOODIES_BASH_PATH}/.bash_ps1"

# Terminal related
export LSCOLORS=GxFxCxDxBxegedabagaced

# bash_history related
source "${GOODIES_BASH_PATH}/.bash_history_clean"
#source "${GOODIES_BASH_PATH}/.bash_history_shared"

# editor
[ ! -L ~/.nanorc ] && ln -s "${GOODIES_BASH_PATH}/.nanorc" ~/.nanorc
export EDITOR=nano

export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
source "${GOODIES_BASH_PATH}/ssh-agent-autostart"

. "$HOME/.local/bin/env"


# Auto-use nvm version from .nvmrc on directory change
autoload_nvmrc() {
  local nvmrc_path
  nvmrc_path="$(nvm_find_nvmrc 2>/dev/null)"

  if [ -n "$nvmrc_path" ]; then
    local nvmrc_node_version
    nvmrc_node_version="$(nvm version "$(cat "${nvmrc_path}")")"

    if [ "$nvmrc_node_version" = "N/A" ]; then
      nvm install
    elif [ "$nvmrc_node_version" != "$(nvm current)" ]; then
      nvm use
    fi
  fi
}

PROMPT_COMMAND="autoload_nvmrc${PROMPT_COMMAND:+;$PROMPT_COMMAND}"
##################

