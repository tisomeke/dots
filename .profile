export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-/home/tiso/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-/home/tiso/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-/home/tiso/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-/home/tiso/.local/state}"
export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"

export GNUPGHOME="$XDG_DATA_HOME/gnupg"
export PI_CODING_AGENT_DIR="$XDG_CONFIG_HOME/pi/agent"
export NPM_CONFIG_INIT_MODULE="$XDG_CONFIG_HOME/npm/config/npm-init.js"
export NPM_CONFIG_CACHE="$XDG_CACHE_HOME/npm"
export NPM_CONFIG_TMP="$XDG_RUNTIME_DIR/npm"
export DOCKER_CONFIG="$XDG_CONFIG_HOME/docker"
export HISTFILE="$XDG_STATE_HOME/bash/history"
COPILOT_HOME=/home/tiso/.local/state/copilot
PYTHON_HISTORY=/home/tiso/.local/state/python/history

