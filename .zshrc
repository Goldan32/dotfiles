# History
HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000
setopt hist_ignore_dups

# Plugins
source ~/.zsh/scripts/plugin_utils.sh
load_plugin zsh-autosuggestions
load_plugin zsh-syntax-highlighting
load_plugin --user jeffreytse --hash 91cafe4a09b6670cb8e761aa413e5f7b9e00816f --patch zsh-vi-mode

hypr_mode() {
  local file="$HOME/.local/.hyprland_mode"
  local mode=normal line

  if [[ -r $file ]]; then
    read -r line < "$file"
    line=${line//[[:space:]]/}
    [[ $line == (normal|corpo) ]] && mode=$line
  fi

  print -r -- $mode
}
mode=$(hypr_mode)

# Disable underline for syntax highlights
(( ${+ZSH_HIGHLIGHT_STYLES} )) || typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[path]=none
ZSH_HIGHLIGHT_STYLES[path_prefix]=none

# Exports
case ":$PATH:" in
    *":$HOME/.cargo/bin:"*) ;;
    *) export PATH="$HOME/.cargo/bin:$PATH" ;;
esac
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) export PATH="$HOME/.local/bin:$PATH" ;;
esac
if [[ $mode == corpo && -d $HOME/.local/programs/pyenv ]]; then
  export PYENV_ROOT="$HOME/.local/programs/pyenv"
  case ":$PATH:" in
    *":$PYENV_ROOT/bin:"*) ;;
    *) export PATH="$PYENV_ROOT/bin:$PATH" ;;
  esac
  eval "$(pyenv init -)"
fi

eval "$(zoxide init zsh)"
alias cd='z'
which nodenv 2>&1 > /dev/null && eval "$(nodenv init - zsh)"

# Defaults
export EDITOR="nvim"
export KERNEL_VERSION="$(uname -r)"

# Aliases
alias grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'
alias ls='ls --color=auto'
alias ll='ls -alF'
alias la='ls -A'
alias lock='hyprlock'
alias cb='wl-copy --trim-newline'
alias v='nvim'
alias f='fzf'
alias gitnorm='git -c core.pager=""'
alias drag='ripdrag'
if command -v bat &> /dev/null; then
    alias cat="bat -pp --theme tokyonight_night"
    alias less="bat -p --theme tokyonight_night"
fi
if [[ "$TERM" == "xterm-kitty" ]]; then
    alias ssh="kitten ssh"
    alias clear="printf '\033[2J\033[3J\033[H\'\r"
fi
if [[ $mode == corpo ]]; then
    alias fd='fdfind'
fi

# Functions
hg () { rg -N "$1" $HISTFILE }

bflash () {
    if [ $# -ne 2 ]; then echo "bflash img_file location"; exit 1; fi
    bmaptool create "$1" > "$1.bmap" && \
    bmaptool copy "$1" "$2" && \
    rm "$1.bmap"
}

fm() {
    if ! command -v nnn &> /dev/null; then
        echo "No file manager installed"
        return 1
    fi
    local tmp="$(mktemp)"
    NNN_TMPFILE="$tmp" nnn "$@"
    [ -s "$tmp" ] && . "$tmp"
    rm -f "$tmp"
}

detach() {
    if (( $# == 0 )); then
        echo "usage: detach <command> [args...]" >&2
        return 1
    fi

    if ! (( $+commands[$1] || $+functions[$1] || $+aliases[$1] )); then
        echo "detach: command not found: $1" >&2
        return 127
    fi

    if (( $+commands[setsid] )); then
        setsid -f "$@" </dev/null >/dev/null 2>&1
    else
        nohup "$@" </dev/null >/dev/null 2>&1 &!
    fi
}

open() { detach xdg-open "$@"; }


if [[ $mode == corpo ]]; then
    export NVIM_BIN="${HOME}/.local/share/bob/nvim-bin/nvim"
fi

# Keybinds
bindkey -M vicmd "k" history-beginning-search-backward
bindkey -M vicmd "j" history-beginning-search-forward
bindkey -r "^[c"
zvm_bindkey vicmd 'a'  zvm_append_eol

UNTRACKED_ENV="${HOME}/.zsh/local/env.sh"
if [ -f ${UNTRACKED_ENV} ]; then
    . ${UNTRACKED_ENV}
fi

# Prompt
PCOLOR=${PCOLOR:-'#FF0000'}
PROMPT_M='%F'{"${PCOLOR}"'}%m%f'

autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats '%b '
setopt PROMPT_SUBST
NEWLINE=$'\n'
PROMPT='%F{blue}%T%f %F{#D1FFBD}%n%f@${PROMPT_M} %B%F{cyan}%~%f%b %F{#FFA500}${vcs_info_msg_0_}%f%F{#0000FF}${CC%% *}%f${NEWLINE}%B%F{green}❯%f%b '
