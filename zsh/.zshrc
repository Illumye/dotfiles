HISTFILE=$HOME/.zhistory
HISTSIZE=12000
SAVEHIST=10000
setopt SHARE_HISTORY HIST_EXPIRE_DUPS_FIRST

autoload -U compinit && compinit
autoload -U bashcompinit && bashcompinit

[[ -r ~/.dircolors ]] && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"

alias ls='lsd'
alias ll='lsd -l'
alias la='lsd -a'
alias lla='lsd -la'
alias grep='grep --color=auto'

alias pacown='pacman -Qo'
alias pacfiles='pacman -Ql'
alias pacfind='pacman -F'
alias yclean='yay -Sc'

pacfzf() {
  pacman -Slq | fzf -m --preview 'pacman -Si {}' | xargs -ro yay -S
}

[[ -s $BUN_INSTALL/_bun ]] && source $BUN_INSTALL/_bun
eval "$(register-python-argcomplete pipx)"
[[ -r $HOME/.opam/opam-init/init.zsh ]] && source $HOME/.opam/opam-init/init.zsh &>/dev/null

eval "$(starship init zsh)"
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

print -P "Terminal lancé à [%B%F{yellow}%*%f%b]"
 
alias crc='tmux -L claude attach -t rc'
alias crc-restart='systemctl --user restart claude-rc'
alias crc-logs='journalctl --user -u claude-rc -f'
eval $(opam env --switch=default)
