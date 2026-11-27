# Set any helper functions used by your antidote config.
function is-macos() {
  [[ $OSTYPE == darwin* ]]
}

#Prevent history from storing secrets, keys. Start with a space before the command to make history ignore it.
HISTORY_IGNORE="(ls*|cat*|*AWS*|*SECRET*|*KEY*|*PASS*|*DBT_*|*SNOWFLAKE_*|*DEEPSEEK_*)"
setopt HIST_IGNORE_SPACE

export CLICOLOR=1
export LSCOLORS=gxFxCxDxBxegedabagaced

zstyle ':plugin:ez-compinit' compstyle zshzoo
zstyle ':plugin:ez-compinit' use-cache yes

# Activate antidote for zsh plugins. Refer https://getantidote.github.io/install
source $(brew --prefix)/opt/antidote/share/antidote/antidote.zsh

# $ZDOTDIR is defined in ~/.zshenv file. Default value of ZDOTDIR is ~/$HOME
if [ -f $ZDOTDIR/.zsh_plugins.txt ]; then
    # initialise plugins statically with ${ZDOTDIR:-~}/.zsh_plugins.txt
    antidote load
fi

#to know antidote home, use `antidote home`
#to clear out zsh plugins, use `rm -rf $(antidote home) && rm ~/.config/zsh/.zsh_plugins.zsh`
#to list installed plugins, use `antidote list`
#to update plugins, use `antidote update`

# Completion for kitty
if command -v kitty >/dev/null 2>&1; then
  kitty + complete setup zsh | source /dev/stdin
fi
export OPENSSL_ROOT_DIR=/opt/homebrew/opt/openssl@1.1

# complete -o nospace -C /opt/homebrew/bin/terraform terraform

# Example: Use a subtle green background for found matches
export HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_FOUND='bg=green,fg=black,bold'

# Example: Use a less alarming yellow for not found
export HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_NOT_FOUND='bg=yellow,fg=black'

# for zsh-history-search plugin. Movement setting.
zle -N history-beginning-search-backward-end history-search-end
zle -N history-beginning-search-forward-end history-search-end
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

export DOCKER_CONFIG="$HOME/.config/docker"
export PATH="/opt/homebrew/opt/curl/bin:$PATH"
export PATH='/Users/dross/.duckdb/cli/latest':$PATH
export PATH="/opt/homebrew/opt/rsync/bin:$PATH"
export PATH="$(brew --prefix git)/bin:$PATH"
eval "$(uv generate-shell-completion zsh)"

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/dross/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/dross/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/dross/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/dross/google-cloud-sdk/completion.zsh.inc'; fi

