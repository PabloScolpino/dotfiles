if [ -n "$(command -v eza)" ]
then
  alias ls="eza -l"
  alias l="eza -l"
  alias lt="eza -l -T --level=3"
  alias lrt="eza -l --sort=modified --reverse"
  alias a="clear;eza -l"
else
  alias l="ls -l -G"
  alias a="clear;ls -l -G"
fi

alias ap='ansible-playbook'

if [ -n "$(command -v nvim)" ]
then
  alias vi='nvim'
fi

alias mutt='cd ~/attachments && neomutt'

alias screen='screen -D -RR'
alias mux='tmuxinator'

alias tnew='tmate -S /tmp/tmate.sock new-session'
alias trw='tmate -S /tmp/tmate.sock display -p "#{tmate_ssh}"'
alias tro='tmate -S /tmp/tmate.sock display -p "#{tmate_ssh_ro}"'

alias rerun='rerun --no-notify'
# Prefer the Compose plugin and fall back to the standalone docker-compose
# binary. Decided on each call, so PATH order at shell startup doesn't matter.
unalias dc dcb dce dcr dcu 2>/dev/null
__dotfiles_compose() {
  if docker compose version >/dev/null 2>&1; then
    docker compose "$@"
  else
    docker-compose "$@"
  fi
}
dc()  { __dotfiles_compose "$@"; }
dcb() { __dotfiles_compose build "$@"; }
dce() { __dotfiles_compose exec "$@"; }
dcr() { __dotfiles_compose run --rm "$@"; }
dcu() { __dotfiles_compose up --build "$@"; }

alias docker_clean_logs='sudo find /var/lib/docker/containers -name "*.log"  -exec truncate -s 0 {} \;'

alias k='kubectl'

platform=$(uname)
if [ "$platform" = 'Darwin' ]; then
  alias lsports='sudo lsof -iTCP -sTCP:LISTEN -n -P'
fi

alias ght='~/bin/codespace_tunel'
alias ghs='~/bin/codespace_ssh'

alias c='mise exec node@24.11.1 -- claude'
