# Two-line Nerd Font prompt:
#   ╭─  user@host │  ~/path │  branch ● │  12:34 │ ✔
#   ╰─❯
# Icons live outside \[...\] so bash still calculates line width correctly;
# only ANSI colour escapes are wrapped as non-printing.

_theme_prompt() {
    local exit_code=$?
    local esc=$'\e'
    local reset="\[${esc}[0m\]"
    local bold="\[${esc}[1m\]"
    local dim="\[${esc}[38;5;240m\]"

    local c_user="\[${esc}[38;5;39m\]"
    local c_host="\[${esc}[38;5;45m\]"
    local c_dir="\[${esc}[38;5;75m\]"
    local c_git="\[${esc}[38;5;176m\]"
    local c_dirty="\[${esc}[38;5;214m\]"
    local c_time="\[${esc}[38;5;244m\]"
    local c_ok="\[${esc}[38;5;78m\]"
    local c_err="\[${esc}[38;5;203m\]"
    local c_corner="\[${esc}[38;5;39m\]"

    local icon_user=$'\uf007'      # user
    local icon_folder=$'\uf07c'    # open folder
    local icon_branch=$'\ue0a0'    # git branch
    local icon_clock=$'\uf017'     # clock
    local icon_check=$'\uf00c'     # check
    local icon_cross=$'\uf00d'     # cross
    local icon_lock=$'\uf023'      # lock
    local icon_python=$'\ue73c'    # python

    local sep="${dim}│${reset}"

    local dir="${PWD/#$HOME/\~}"
    if (( ${#dir} > 48 )); then
        local base="${dir##*/}" parent="${dir%/*}"
        parent="${parent##*/}"
        dir="…/${parent}/${base}"
    fi

    local git_part=""
    if command -v git >/dev/null 2>&1 \
        && GIT_OPTIONAL_LOCKS=0 git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        local branch
        branch=$(GIT_OPTIONAL_LOCKS=0 git symbolic-ref --quiet --short HEAD 2>/dev/null \
            || GIT_OPTIONAL_LOCKS=0 git rev-parse --short HEAD 2>/dev/null)
        local dirty=""
        if [ -n "$(GIT_OPTIONAL_LOCKS=0 git status --porcelain 2>/dev/null | head -n 1)" ]; then
            dirty=" ${c_dirty}●${reset}"
        fi
        git_part=" ${sep} ${c_git}${icon_branch} ${branch}${reset}${dirty}"
    fi

    local venv_part=""
    if [ -n "${VIRTUAL_ENV:-}" ]; then
        venv_part=" ${sep} ${c_git}${icon_python} $(basename "$VIRTUAL_ENV")${reset}"
    fi

    local status_part arrow_color
    if (( exit_code == 0 )); then
        status_part="${c_ok}${icon_check}${reset}"
        arrow_color="$c_ok"
    else
        status_part="${c_err}${icon_cross} ${exit_code}${reset}"
        arrow_color="$c_err"
    fi

    local clock
    printf -v clock '%(%H:%M)T' -1

    local user_color="$c_user" lock=""
    if (( EUID == 0 )); then
        user_color="$c_err"
        lock="${icon_lock} "
    fi

    PS1="${c_corner}╭─${reset} ${user_color}${icon_user} ${lock}\u@\h${reset} ${sep} ${c_dir}${icon_folder} ${dir}${reset}${git_part}${venv_part} ${sep} ${c_time}${icon_clock} ${clock}${reset} ${sep} ${status_part}"$'\n'"${c_corner}╰─${arrow_color}❯${reset} "
}

case ";${PROMPT_COMMAND:-};" in
    *";_theme_prompt;"*) ;;
    *) PROMPT_COMMAND="_theme_prompt${PROMPT_COMMAND:+;$PROMPT_COMMAND}" ;;
esac
