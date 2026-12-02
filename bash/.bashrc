[[ -f "$HOME"/.config/shell/profile ]] && source "$HOME"/.config/shell/profile

if ! shopt -oq posix; then # not in posix mode
    if [ -f /usr/share/bash-completion/bash_completion ]; then
        . /usr/share/bash-completion/bash_completion
    elif [ -f /etc/bash_completion ]; then
        . /etc/bash_completion
    fi
fi

command -v starship >/dev/null && eval "$(starship init bash)"
command -v zoxide >/dev/null && eval "$(zoxide init bash)"
