# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Enable bash completion
if [[ -r /usr/share/bash-completion/bash_completion ]]; then
  . /usr/share/bash-completion/bash_completion
fi

# Better completion behavior
bind 'set show-all-if-ambiguous on'
bind 'set completion-ignore-case on'
bind 'set menu-complete-display-prefix on'

alias ls='ls --color=auto'
alias grep='grep --color=auto'
# RARS with better Swing font antialiasing
alias rars='java -Dawt.useSystemAAFontSettings=on -Dswing.aatext=true -jar ~/rars/rars.jar'

# eval "$(starship init bash)"

# >>> Codex installer >>>
export PATH="$HOME/.local/bin:$PATH"
# <<< Codex installer <<<

export ANDROID_HOME="$HOME/Android/Sdk/"
export PATH="$ANDROID_HOME/platform-tools:$PATH"

# Minimal colored Bash prompt
PS1='\[\e[1;34m\]\W\$\[\e[0m\] '

# Syntax highlighting and autosuggestions
[[ -f /usr/share/blesh/ble.sh ]] && source /usr/share/blesh/ble.sh
