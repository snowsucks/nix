# comp
zmodload zsh/complist
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{242}-- %d --%f'
zstyle ':completion:*' squeeze-slashes true
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ${XDG_CACHE_HOME:-$HOME/.cache}/zsh/compcache
bindkey -M menuselect '^[[Z' reverse-menu-complete

# binds
WORDCHARS='*?_[]~&;!#$%^(){}<>'

bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word
bindkey '^[[1;3D' backward-word
bindkey '^[[1;3C' forward-word
bindkey '^H'      backward-kill-word
bindkey '^[^?'    backward-kill-word
bindkey '^[[3;5~' kill-word
bindkey '^[[3~'   delete-char
bindkey '^[[H'    beginning-of-line
bindkey '^[OH'    beginning-of-line
bindkey '^[[F'    end-of-line
bindkey '^[OF'    end-of-line
bindkey '^U'      backward-kill-line
bindkey '^ '      autosuggest-accept

autoload -Uz edit-command-line; zle -N edit-command-line
bindkey '^X^E' edit-command-line

# prompt
zmodload zsh/datetime
_p_preexec() { _p_t0=$EPOCHREALTIME }
_p_precmd() {
  local st=$? dur='' git='' host='' b d=''
  if [[ -n $_p_t0 ]]; then
    local -i s=$(( EPOCHREALTIME - _p_t0 ))
    if (( s >= 60 )); then dur=" %F{180}$((s/60))m$((s%60))s%f"; elif (( s >= 3 )); then dur=" %F{180}${s}s%f"; fi
    unset _p_t0
  fi

  if b=$(git symbolic-ref --short -q HEAD 2>/dev/null || git rev-parse --short -q HEAD 2>/dev/null); then
    [[ -n $(git status --porcelain -unormal 2>/dev/null) ]] && d='%F{218}*'
    git=" %F{242}${b//\%/%%}$d%f"
  fi

  [[ -n $SSH_CONNECTION ]] && host='%F{242}%n@%m%f '

  PROMPT="
${host}%F{111}%(4~|…/%3~|%~)%f${git}${dur}
%(?.%F{150}.%F{203})❯%f "
  return $st
}
autoload -Uz add-zsh-hook
add-zsh-hook preexec _p_preexec
add-zsh-hook precmd  _p_precmd
PROMPT2='%F{242}…%f '
