export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"

autoload -U compinit
compinit

autoload -U bashcompinit
bashcompinit

setopt SHARE_HISTORY
HISTFILE=$HOME/.zhistory
SAVEHIST=1000
HISTSIZE=999
setopt HIST_EXPIRE_DUPS_FIRST

eval "$(starship init zsh)"
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

if [ -x /usr/bin/dircolors ]; then
	test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
	alias ls='ls --color=auto'

	alias grep='grep --color=auto'
	alias fgrep='fgrep --color=auto'
	alias egrep='egrep --color=auto'
fi

export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

alias ls="lsd"
alias ll="lsd -l"
alias la="lsd -a"
alias lla="lsd -la"

export GEM_HOME=/home/illumye/.ruby
export PATH=$PATH:/home/illumye/.spicetify:/home/illumye/.ruby/bin


BYELLOW='\033[01;33m'
BBLUE='\033[1;34m'
BRED='\033[1;31m'
NC='\033[0m'

echo -e "Terminal lancé à [${BYELLOW}$(date +"%T")${NC}]"


# bun completions
[ -s "/home/illumye/.bun/_bun" ] && source "/home/illumye/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Created by `pipx` on 2024-08-27 08:41:51
export PATH="$PATH:/home/illumye/.local/bin"
eval "$(register-python-argcomplete pipx)"

# Install Ruby Gems to ~/gems
export GEM_HOME="$HOME/gems"
export PATH="$HOME/gems/bin:$PATH"

export PATH="$HOME/Odin:$PATH"
. "/home/illumye/.deno/env"

# BEGIN opam configuration
# This is useful if you're using opam as it adds:
#   - the correct directories to the PATH
#   - auto-completion for the opam binary
# This section can be safely removed at any time if needed.
[[ ! -r '/home/illumye/.opam/opam-init/init.zsh' ]] || source '/home/illumye/.opam/opam-init/init.zsh' > /dev/null 2> /dev/null
# END opam configuration
