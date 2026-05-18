export PREFIX_HOME="$HOME/.local"
export DEV_HOME="$HOME/sgoinfre"

export PKG_CONFIG_PATH="$PREFIX_HOME/lib/pkgconfig:$PREFIX_HOME/lib64/pkgconfig:$PKG_CONFIG_PATH"
export PKG_CONFIG_SYSROOT_DIR="$PREFIX_HOME"

#export LD_LIBRARY_PATH="$PREFIX_HOME/lib:$PREFIX_HOME/lib64:$LD_LIBRARY_PATH"
#export CFLAGS="-I$PREFIX_HOME/include"
#export LDFLAGS="-L$PREFIX_HOME/lib -L$PREFIX_HOME/lib64"

#export CARGO_HOME="$DEV_HOME/cargo"
#export RUSTUP_HOME="$DEV_HOME/rustup"

#export NVM_DIR="$DEV_HOME/nvm"
#[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"

export PATH="$PREFIX_HOME/bin/scripts:$PREFIX_HOME/bin:$PATH"

export COLORTERM="truecolor"

HISTSIZE=10000000
SAVEHIST=10000000
HISTFILE=~/.cache/zsh/history
HIST_STAMPS="yyyy-mm-dd"

# Use the permanent backup instead of ~/.cache
if [ -f "$HOME/.local/share/wal/colors.sh" ]; then
    source "$HOME/.local/share/wal/colors.sh"
fi

# Apply terminal sequences from backup
if [[ -f "$HOME/.local/share/wal/sequences" ]]; then
    cat "$HOME/.local/share/wal/sequences"
    # Restore cache so neopywal finds the file at its default path too
    if [[ ! -d "$HOME/.cache/wal" ]]; then
        mkdir -p "$HOME/.cache/wal"
        cp -rf "$HOME/.local/share/wal/"* "$HOME/.cache/wal/"
    fi
fi

setopt prompt_subst interactive_comments inc_append_history share_history

autoload -U colors && colors

autoload -Uz vcs_info
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git*' check-for-changes true
zstyle ':vcs_info:git*' formats " %F{$color3} %f%F{$color7}%b%f%F{$color1}%u%f"
zstyle ':vcs_info:git*' actionformats " %F{$color3} %f%F{$color7}%b%f %F{$color1}(%a)%f"

precmd() {
    vcs_info
}

# Right side time
export RPROMPT='%F{$color7}%*%f'

# Primary prompt
PS1='%B%F{$color3}[%F{$color7}%n@%m %F{$color1}%~%F{$color3}]%f%b ${vcs_info_msg_0_}%B%(?..[%F{$color1}%?%f])%b %# '
#PS1='%B%F{$color3}[%F{$color7}%n@%m %F{$color1}%~%F{$color3}]%f%b ${vcs_info_msg_0_} %# '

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

alias francinette="$HOME"/francinette/tester.sh
alias paco="$HOME"/francinette/tester.sh

if [[ "$TERM_PROGRAM" == "vscode" ]]; then
    . "$(code --locate-shell-integration-path zsh)"
fi
