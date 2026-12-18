if status is-interactive
# Commands to run in interactive sessions can go here
zoxide init fish | source
set -gx LD_LIBRARY_PATH /home/tiso/Apps/AI/llama.cpp/build/bin $LD_LIBRARY_PATH
# fzf to use fd
set -Ux FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow --exclude .git'
set -Ux FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"
set -Ux FZF_ALT_C_COMMAND 'fd --type d --hidden --follow --exclude .git'
end
