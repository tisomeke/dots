if status is-interactive
# no welcome message on startup
set -g fish_greeting

# add ~/.local/bin to PATH
fish_add_path --prepend "$HOME/.local/bin"

# Commands to run in interactive sessions can go here
zoxide init fish | source

# fzf
set -Ux FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow --exclude .git'
set -Ux FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"
set -Ux FZF_ALT_C_COMMAND 'fd --type d --hidden --follow --exclude .git'

end
