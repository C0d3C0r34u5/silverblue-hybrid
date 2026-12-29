# eza: modern ls replacement with Nerd Font icons and grouped directories.
# Remove any pre-existing ls/ll/la aliases (e.g. Fedora's colorls.sh) before
# defining functions, otherwise bash fails parsing "ls()" while the alias
# exists. Icons forced on with --icons=always.
unalias ls ll la 2>/dev/null || true
ls() { command eza --icons=always --group-directories-first "$@"; }
ll() { command eza -l --icons=always --group-directories-first "$@"; }
la() { command eza -la --icons=always --group-directories-first "$@"; }
