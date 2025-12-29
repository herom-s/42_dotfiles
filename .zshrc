export PATH="$HOME/.local/bin/scripts:$HOME/.local/bin:$PATH"

export PREFIX_HOME="$HOME/.local"
export PKG_CONFIG_PATH="$PREFIX_HOME/lib/pkgconfig:$PREFIX_HOME/lib64/pkgconfig:$PKG_CONFIG_PATH"
export LD_LIBRARY_PATH="$PREFIX_HOME/lib:$PREFIX_HOME/lib64:$LD_LIBRARY_PATH"
export CFLAGS="-I$PREFIX_HOME/include"
export LDFLAGS="-L$PREFIX_HOME/lib -L$PREFIX_HOME/lib64"


autoload -U colors && colors
autoload -Uz vcs_info
setopt prompt_subst interactive_comments inc_append_history share_history
HISTSIZE=10000000
SAVEHIST=10000000
HISTFILE=~/.cache/zsh/history
HIST_STAMPS="yyyy-mm-dd"

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git*' formats '%F{#bd93f9}%b%f%F{#50fa7b}%u%f%F{#8be9fd}%a%f%F{#ff5555}%m%f'
precmd() { vcs_info }

# Right‑side time
export RPROMPT='%F{#8be9fd}%*%f'

# Primary prompt
PS1='%B%F{#ff79c6}[%F{#50fa7b}%n@%m %F{#bd93f9}%~%F{#ff79c6}]%f%b ${vcs_info_msg_0_}%B%(?..[%F{#ff5555}%?%f])%b %# '

# Completion
autoload -U compinit && compinit -u
zstyle ':completion::complete:*' use-cache on
zstyle ':completion::complete:*' cache-path ~/.cache/zsh/completion

# Plugins
source ~/.local/src/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.local/src/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Aliases and custom functions
[ -r ~/.zsh_aliases ] && source ~/.zsh_aliases

# fzf (if installed)
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

alias francinette=/nfs/homes/hermarti/francinette/tester.sh

alias paco=/nfs/homes/hermarti/francinette/tester.sh

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
