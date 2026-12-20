[[ -f ~/.config/bash/desktop.sh ]] && . ~/.config/bash/desktop.sh

fastfetch --logo ~/logos/bb.txt --logo-padding-left 2

if command -v tmux >/dev/null 2>&1 && [ -z "$TMUX" ] && [[ $- == *i* ]] && [[ $(tty) != /dev/tty* ]]; then
    tmux attach-session 2>/dev/null || tmux new-session
fi

eval "$(starship init bash)"
eval "$(zoxide init bash)"

export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
export PATH="$PATH:$HOME/.local/bin"
export PATH="$PATH:$HOME/.cargo/bin"

nt() { nvim +terminal +startinsert; }
