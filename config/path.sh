if [ -n "${HOMEBREW_PREFIX}" ] && [ -d "${HOMEBREW_PREFIX}/bin" ]; then
    export PATH="${HOMEBREW_PREFIX}/bin:$PATH"
fi

if [ -d "$HOME/bin" ]; then
    export PATH="$HOME/bin:$PATH"
fi

if [ -d "${DOTFILES_PATH}/bin" ]; then
    export PATH="${DOTFILES_PATH}/bin:$PATH"
fi

if [ -d "$HOME/.cargo/bin" ]; then
    export PATH="$HOME/.cargo/bin:$PATH"
fi

if [ -d "/opt/homebrew/opt/libpq/bin" ]; then
    export PATH="/opt/homebrew/opt/libpq/bin:$PATH"
fi

if [ -d "$HOME/.krew/bin" ]; then
    export PATH="$HOME/.krew/bin:$PATH"
fi

if [ -d "$HOME/.local/bin" ]; then
    export PATH="$HOME/.local/bin:$PATH"
fi

# Non-interactive shells (tmux panes, overmind, cron) never source .zshrc, so
# `mise activate` never runs there. The shims keep tool resolution correct.
if [ -d "$HOME/.local/share/mise/shims" ]; then
    export PATH="$HOME/.local/share/mise/shims:$PATH"
fi
