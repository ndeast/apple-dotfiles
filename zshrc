# Tmux attachment (keep this at the top)
if [ -z "$TMUX" ]
then
    tmux attach -t TMUX || tmux new -s TMUX
fi

# Initialize Antidote
source ${ZDOTDIR:-~}/.antidote/antidote.zsh
antidote load

# Antidote plugins - create ~/.zsh_plugins.txt file (see below)
# The plugins are managed via ~/.zsh_plugins.txt instead of inline

# Completions setup
fpath+=(~/.zfunc)
autoload -U compinit && compinit

# Z (rupa's z) - installed via Antidote or manually
if command -v brew >/dev/null 2>&1; then
    [ -f $(brew --prefix)/etc/profile.d/z.sh ] && source $(brew --prefix)/etc/profile.d/z.sh
fi

# Autosuggest highlighting
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=5'

# Rose Pine theme
source ~/.config/fzf/shell/completion.zsh  # If using fzf
source ~/.config/fzf/shell/key-bindings.zsh

# The rose-pine-zsh plugin will set the theme automatically
# If you need to manually set it:
export TERM=xterm-256color
