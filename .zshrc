typeset -U path PATH
typeset -U ld_library_path LD_LIBRARY_PATH

ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

path+=(
    "$HOME/.local/bin"
    "$HOME/.cargo/bin"
    /snap/bin
    /opt/gcc-15/bin
)
ld_library_path+=('/opt/gcc-15/lib64')

if [ ! -d "$ZINIT_HOME" ]; then
	mkdir -p "$(dirname "$ZINIT_HOME")"
	git clone https://github.com/zdharma-continuum/zinit "$ZINIT_HOME"
fi

source "${ZINIT_HOME}/zinit.zsh"

# Add in zsh plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab

# Add in snippets
zinit snippet OMZP::git
zinit snippet OMZP::command-not-found

autoload -U compinit && compinit

zinit cdreplay -q
OMP_DISABLE_TITLE=true
eval "$(oh-my-posh init zsh --config $HOME/.config/ohmyposh/base.toml)"

bindkey '^f' autosuggest-accept
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

# History

HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'

alias ls='ls --color'
unalias zi

# Git aliases
alias g='git'
alias gs='git status'
alias gd='git diff'
alias gds='git diff --stage'
alias gp='git push'
alias gpl='git pull'
alias gl='git log'
alias gc='git commit'
alias gcm='git commit -m'
alias gca='git commit --amend --no-edit'
alias gcam='git commit --amend'
alias ga='git add'
alias gaa='git add --all'
alias gst='git stash'
alias gstp='git stash pop'
alias gch='git checkout'
alias gaap='git add --all && git commit --amned --no-edit && git push -f'
alias gf='git fetch'


[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

eval "$(zoxide init --cmd cd zsh)"


if [[ ":$LD_LIBRARY_PATH:" != *":/opt/gcc-15/lib64:"* ]]; then
    export LD_LIBRARY_PATH=/opt/gcc-15/lib64:$LD_LIBRARY_PATH
fi
