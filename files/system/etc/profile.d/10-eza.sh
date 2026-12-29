# eza: modern ls replacement with Nerd Font icons and grouped directories.
# Works for: ls, ls -l, ls -la, ll, la
if command -v eza >/dev/null 2>&1; then
    alias ls='eza --icons=auto --group-directories-first'
    alias ll='eza -l --icons=auto --group-directories-first'
    alias la='eza -la --icons=auto --group-directories-first'
fi
