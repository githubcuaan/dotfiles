# zmodload zsh/zprof

source $HOME/.config/zsh/01-env.zsh
source $HOME/.config/zsh/02-plugins.zsh
source $HOME/.config/zsh/03-keybindings.zsh
source $HOME/.config/zsh/04-aliases.zsh
source $HOME/.config/zsh/05-functions.zsh
source $HOME/.config/zsh/06-tools.zsh

# zprof


# Added by Antigravity CLI installer
export PATH="/home/andev/.local/bin:$PATH"
export PATH="$HOME/.pub-cache/bin:$PATH"

if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi

. "$HOME/.config/laravel-cli/env.sh"
