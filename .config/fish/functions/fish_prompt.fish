function fish_prompt --description 'Modern two-line prompt'
    # Save the status of the previous command before anything else runs.
    set -l last_pipestatus $pipestatus
    set -l last_status $status
    set -lx __fish_last_status $last_status

    set -l is_root 0
    if functions -q fish_is_root_user; and fish_is_root_user
        set is_root 1
    end

    set -l c_reset (set_color normal)
    set -l c_dim (set_color brblack)
    set -l c_dir (set_color (test $is_root -eq 1; and echo $fish_color_cwd_root; or echo $fish_color_cwd))
    set -l c_git (set_color magenta)
    set -l c_dirty (set_color yellow)
    set -l c_error (set_color $fish_color_status)
    set -l c_arrow_error (set_color --bold $fish_color_status)
    set -l c_arrow_ok (set_color --bold green)
    set -l c_user (set_color $fish_color_user)

    # Top line: time, optional user@host, cwd, git branch
    printf '%s%s%s ' "$c_dim" (date +%H:%M) "$c_reset"

    if test $is_root -eq 1 -o -n "$SSH_CONNECTION"
        printf '%s%s@%s%s ' "$c_user" "$USER" (prompt_hostname) "$c_reset"
    end

    printf '%s%s%s' "$c_dir" (prompt_pwd) "$c_reset"

    if command git rev-parse --is-inside-work-tree >/dev/null 2>&1
        set -l branch (command git symbolic-ref --quiet --short HEAD 2>/dev/null)
        if test -z "$branch"
            set branch (command git rev-parse --short HEAD 2>/dev/null)
        end
        if test -n "$branch"
            set -l dirty (command git status --porcelain 2>/dev/null)
            printf ' %s%s%s' "$c_git" "$branch" "$c_reset"
            if test -n "$dirty"
                printf '%s*%s' "$c_dirty" "$c_reset"
            end
        end
    end

    # Show how long a slow command took.
    if test -n "$CMD_DURATION"; and test "$CMD_DURATION" -gt 2000
        printf ' %s%ss%s' "$c_dim" (math -s1 "$CMD_DURATION / 1000") "$c_reset"
    end

    # Show failed exit codes.
    if test $last_status -ne 0
        printf ' %s[%s]%s' "$c_error" (string join '|' -- $last_pipestatus) "$c_reset"
    end

    # Second line: prompt character, colored by status
    printf '\n'
    if test $is_root -eq 1
        printf '%s>%s ' "$c_arrow_error" "$c_reset"
    else if test $last_status -ne 0
        printf '%s>%s ' "$c_arrow_error" "$c_reset"
    else
        printf '%s>%s ' "$c_arrow_ok" "$c_reset"
    end
end
