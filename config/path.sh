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

# Non-interactive zsh (`zsh -c`, zsh scripts) loads this through .zshenv but
# never runs .zshrc, so `mise activate` doesn't run there. The shims keep tool
# resolution correct.
mise_shims="${MISE_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/mise}/shims"
if [ -d "$mise_shims" ]; then
    export PATH="$mise_shims:$PATH"
fi
unset mise_shims
