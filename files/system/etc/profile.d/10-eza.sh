# eza: modern ls replacement with Nerd Font icons and grouped directories.
# Shell functions (not aliases) so they persist reliably in every interactive
# bash session; icons forced on with --icons=always.
ls() { command eza --icons=always --group-directories-first "$@"; }
ll() { command eza -l --icons=always --group-directories-first "$@"; }
la() { command eza -la --icons=always --group-directories-first "$@"; }
