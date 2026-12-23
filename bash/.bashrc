export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
export PATH="$PATH:$HOME/.local/bin"
export PATH="$PATH:$HOME/.cargo/bin"
export EDITOR="nvim"

[[ -f ~/.config/bash/desktop.sh ]] && . ~/.config/bash/desktop.sh

in_tty() { [[ $(tty) == /dev/tty* ]]; }

fastfetch --logo ~/logos/bb.txt --logo-padding-left 2

if command -v tmux >/dev/null 2>&1 && [ -z "$TMUX" ] && [[ $- == *i* ]] && ! in_tty; then
    tmux attach-session 2>/dev/null || tmux new-session
fi

in_tty || eval "$(starship init bash)"
eval "$(zoxide init bash)"

nt() { nvim +terminal +startinsert; }
y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}
j() { just; }

unset -f in_tty
