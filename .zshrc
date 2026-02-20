# ─────────────────────────────────────────────────────────────────────────────
# ~/.zshrc — Created by Sahith
# ─────────────────────────────────────────────────────────────────────────────

# Ensure running interactively
[[ $- != *i* ]] && return

# ─── Pywal — Wallpaper Color Scheme ──────────────────────────────────────────
# Source wal colors so terminal matches current wallpaper
(cat ~/.cache/wal/sequences &)
[ -f ~/.cache/wal/colors.sh ] && source ~/.cache/wal/colors.sh

# ─── Environment ─────────────────────────────────────────────────────────────
export LANG=en_US.UTF-8
export EDITOR=nvim
export VISUAL=nvim
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export BAT_THEME="base16"

# PATH
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"
# Oracle client — only load if installed
if [ -d "/usr/lib/oracle/21/client64" ]; then
    export ORACLE_HOME=/usr/lib/oracle/21/client64
    export PATH="$PATH:$ORACLE_HOME/bin"
    export LD_LIBRARY_PATH="$ORACLE_HOME/lib"
fi

# Deduplicate PATH entries
typeset -U PATH

# ─── History ─────────────────────────────────────────────────────────────────
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
HISTDUP=erase
setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_SPACE
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_FIND_NO_DUPS

# ─── Options ─────────────────────────────────────────────────────────────────
setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt EXTENDED_GLOB
setopt NO_BEEP
setopt INTERACTIVE_COMMENTS

# ─── Keybinds ────────────────────────────────────────────────────────────────
bindkey -e
bindkey '^[[A' history-search-backward   # Up arrow
bindkey '^[[B' history-search-forward    # Down arrow
bindkey '^[[1;5C' forward-word           # Ctrl+Right
bindkey '^[[1;5D' backward-word          # Ctrl+Left
bindkey '^[[H'  beginning-of-line        # Home
bindkey '^[[F'  end-of-line              # End
bindkey '^[[3~' delete-char              # Delete

# ─── Zinit ───────────────────────────────────────────────────────────────────
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [ ! -d "$ZINIT_HOME" ]; then
    mkdir -p "$(dirname "$ZINIT_HOME")"
    git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "${ZINIT_HOME}/zinit.zsh"

# Plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab

# ─── Completion ──────────────────────────────────────────────────────────────
autoload -Uz compinit && compinit
zinit cdreplay -q

zstyle ':completion:*' matcher-list 'm:{A-Za-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:*' use-fzf-default-opts yes
zstyle ':fzf-tab:*' fzf-flags --height=17
zstyle ':fzf-tab:complete:*' fzf-preview '
if [ -d "$realpath" ]; then
    eza --icons --tree --level=2 --color=always "$realpath"
elif [ -f "$realpath" ]; then
    bat -n --color=always --line-range :500 "$realpath"
fi
'

# ─── FZF ─────────────────────────────────────────────────────────────────────
eval "$(fzf --zsh)"

# FZF — colors from pywal (matches your wallpaper automatically)
export FZF_DEFAULT_OPTS="
  --color=bg+:${color0:-#313244},bg:${color0:-#1E1E2E},spinner:${color6:-#F5E0DC},hl:${color1:-#F38BA8}
  --color=fg:${color7:-#CDD6F4},header:${color1:-#F38BA8},info:${color5:-#CBA6F7},pointer:${color6:-#F5E0DC}
  --color=marker:${color4:-#B4BEFE},fg+:${color7:-#CDD6F4},prompt:${color5:-#CBA6F7},hl+:${color1:-#F38BA8}
  --color=border:${color8:-#313244},label:${color7:-#CDD6F4}
  --border=rounded --prompt='  ' --pointer='▶' --marker='✓'"

export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'

# ─── Aliases ─────────────────────────────────────────────────────────────────

# ls → eza
alias ls='eza --icons --color=always'
alias ll='eza --icons --color=always -l'
alias la='eza --icons --color=always -a'
alias lla='eza --icons --color=always -la'
alias lt='eza --icons --color=always -a --tree --level=1'
alias ltt='eza --icons --color=always -a --tree --level=2'

# cat → bat
alias cat='bat --paging=never'
alias bat='bat --paging=never'

# grep with color
alias grep='grep --color=always'

# Navigation shortcuts
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
# alias ~='cd ~'   # Removed: overrides tilde expansion globally, can break things

# Editor
alias v='nvim'
alias vi='nvim'
alias vim='nvim'

# Git
alias g='git'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit -m'
alias gca='git commit --amend'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gd='git diff'
alias gds='git diff --staged'
alias gl='git log --oneline --graph --decorate --all'
alias gp='git push'
alias gpf='git push --force-with-lease'
alias gpl='git pull'
alias gs='git status -sb'
alias gst='git stash'
alias gstp='git stash pop'
alias grt='git restore'
alias grts='git restore --staged'

# System
alias reload='source ~/.zshrc'
alias zshrc='$EDITOR ~/.zshrc'
alias clr='clear'
alias df='df -h'
alias du='du -sh'
alias free='free -h'
alias psa='ps aux'           # renamed: 'ps' override breaks custom flags like ps -ef
alias psg='ps aux | grep'
alias ip='ip -color=auto'

# Fun / Personal
alias cbonsai='cbonsai -l -i -w 1'
alias wall='~/.local/bin/newlook'
alias battery='upower -i /org/freedesktop/UPower/devices/battery_BAT0'
alias grind='cd ~/Gg && ./grindstone.sh 2>/dev/null || echo "grindstone not found at ~/Gg"'

# Oracle / Docker
# Usage: scott → prompts for password securely
alias scott='sqlplus system/@//localhost:1521/XE'
alias onkarna='docker start oracle-xe'

# ─── Functions ───────────────────────────────────────────────────────────────

# mkdir + cd in one step
mkcd() { mkdir -p "$1" && cd "$1"; }

# Go up N directories: up 3
up() {
    local d=""
    for ((i=1; i<=${1:-1}; i++)); do d="../$d"; done
    cd "$d" || return
}

# Universal archive extractor
extract() {
    if [ -f "$1" ]; then
        case "$1" in
            *.tar.bz2)  tar xjf "$1"   ;;
            *.tar.gz)   tar xzf "$1"   ;;
            *.tar.xz)   tar xJf "$1"   ;;
            *.tar.zst)  tar --zstd -xf "$1" ;;
            *.bz2)      bunzip2 "$1"   ;;
            *.gz)       gunzip "$1"    ;;
            *.zip)      unzip "$1"     ;;
            *.7z)       7z x "$1"      ;;
            *.rar)      unrar x "$1"   ;;
            *.tar)      tar xf "$1"    ;;
            *)          echo "'$1' cannot be extracted via extract()" ;;
        esac
    else
        echo "'$1' is not a valid file"
    fi
}

# Quick HTTP server in current directory
serve() { python3 -m http.server "${1:-8000}"; }

# Show what's using a port
port() { lsof -i :"${1:-80}"; }

# FZF cd — fuzzy jump to any directory
fcd() {
    local dir
    dir=$(fd --type d --hidden --follow --exclude .git 2>/dev/null \
        | fzf --preview 'eza --icons --tree --level=2 --color=always {}') \
    && cd "$dir"
}

# FZF command history
fh() {
    local cmd
    cmd=$(fc -l 1 | awk '{$1=""; print $0}' | fzf --tac --no-sort) && eval "$cmd"
}

# FZF kill a process
fkill() {
    local pid
    pid=$(ps aux | fzf --header='[kill process]' | awk '{print $2}')
    [ -n "$pid" ] && kill -9 "$pid" && echo "Killed PID $pid"
}

# Quick weather
weather() { curl -s "wttr.in/${1:-}?format=3"; }

# ─── Thefuck — Smart Command Correction ──────────────────────────────────────
# After a wrong command, just type: fuck
# It will show the correction and ask to confirm before running
eval "$(thefuck --alias)"

# ─── Tool Integrations ───────────────────────────────────────────────────────

# zoxide — smarter cd
eval "$(zoxide init zsh)"

# Oh-My-Posh prompt
eval "$(oh-my-posh init zsh --config ~/.config/ohmyposh/sahith.omp.json)"
# ^ Copy sahith.omp.json → ~/.config/ohmyposh/sahith.omp.json

# ─── Fastfetch ───────────────────────────────────────────────────────────────
# Run manually with: fastfetch
alias fetch='pokemon-colorscripts --no-title -r > /tmp/pokemon.txt 2>/dev/null && fastfetch --config ~/.config/fastfetch/config.jsonc'

# ─── Local Overrides ─────────────────────────────────────────────────────────
# Machine-specific config — not committed to version control
[ -f ~/.zshrc.local ] && source ~/.zshrc.local

# ─────────────────────────────────────────────────────────────────────────────
# Always end with exit code 0 so OMP doesn't show error sign on startup
true
