export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
export PATH="$PATH:$HOME/.local/bin"
export PATH="$PATH:$HOME/.cargo/bin"
export EDITOR="nvim"

[[ -f ~/.config/bash/desktop.sh ]] && . ~/.config/bash/desktop.sh

[[ $(tty) == /dev/tty* ]] || eval "$(starship init bash)"
eval "$(zoxide init bash)"

alias j=just
alias ls="eza -la --group-directories-first --icons=auto"
alias nv=nvim
alias nt="nvim +terminal +startinsert"

y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}

fastfetch --logo ~/logos/bb.txt --logo-padding-left 2
