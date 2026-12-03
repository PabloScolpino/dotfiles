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
# Use the standalone binary when installed, otherwise the Compose plugin.
if command -v docker-compose >/dev/null 2>&1; then
  _compose='docker-compose'
else
  _compose='docker compose'
fi
alias dc="$_compose"
alias dcb="$_compose build"
alias dce="$_compose exec"
alias dcr="$_compose run --rm"
alias dcu="$_compose up --build"
unset _compose

alias docker_clean_logs='sudo find /var/lib/docker/containers -name "*.log"  -exec truncate -s 0 {} \;'

alias k='kubectl'

platform=$(uname)
if [ "$platform" = 'Darwin' ]; then
  alias lsports='sudo lsof -iTCP -sTCP:LISTEN -n -P'
fi

alias ght='~/bin/codespace_tunel'
alias ghs='~/bin/codespace_ssh'

alias c='mise exec node@24.11.1 -- claude'
