set -x PATH /opt/homebrew/bin $PATH

# gcloud credentials live outside ~/.config, which is this repo: Strands Box refuses a project
# folder that contains a credential store (~/.config/gcloud), and they don't belong in the repo tree.
set -x CLOUDSDK_CONFIG ~/.local/share/gcloud

# Language Default
set -x LANG en_US.UTF-8
set -x LC_ALL en_US.UTF-8
set -x LC_CTYPE en_US.UTF-8

# Rust config
set -x PATH "$HOME/.cargo/bin" $PATH

# mise shims — make mise-managed tools (hk, etc.) available in
# non-interactive contexts (IDE/GUI git, cron, scripts).
# `mise activate` below prepends direct install dirs for interactive use.
set -x PATH $HOME/.local/share/mise/shims $PATH

set -x COLORTERM truecolor

set -x FZF_DEFAULT_COMMAND 'rg --files --no-ignore --hidden --follow --glob "!.git/*"'
