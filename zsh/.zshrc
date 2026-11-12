# ZSH config
export ZSH=/usr/share/oh-my-zsh
export ZSH_THEME=robbyrussell
mkdir -p $HOME/.cache/zsh
export ZSH_COMPDUMP=$HOME/.cache/zsh/.zcompdump-$HOST

plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# History
HISTSIZE=200000
SAVEHIST=100000
setopt inc_append_history hist_ignore_all_dups hist_reduce_blanks hist_expire_dups_first
unsetopt share_history

# fzf
if [[ -t 0 && -o zle ]]; then
	export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border --info=inline"
	source /usr/share/fzf/key-bindings.zsh
fi

# Aliases
alias nf="clear && fastfetch"
alias copy="wl-copy"
alias tt="tmux-setup.sh"

# PATH
typeset -U path PATH
path=(
	$HOME/.dotfiles/scripts/.config/shell_scripts
	$HOME/.cargo/bin
	$HOME/.ghcup/bin
	$HOME/.cabal/bin
	$path
)

# External
source /usr/share/nvm/init-nvm.sh --no-use
