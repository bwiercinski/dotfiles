alias copy='wl-copy'
alias paste='wl-paste'
alias code=codium
alias history='history 0'
alias h='history | grep'
alias ls='ls --color=tty'
alias cal='cal -m'
alias awslocal='aws --endpoint-url http://localhost:4566 --profile localstack'
alias awsdynamo='aws --endpoint-url http://localhost:8000 --profile dynamodb'
alias dateiso='date -u +"%Y-%m-%dT%H:%M:%SZ"'

function go-gitlab() {
  REMOTE="$(git config --get remote.origin.url | tr : / | sed 's/git@/https:\/\//g' | sed 's/\.git$//g')"
  BRANCH="${2:-$(git rev-parse --abbrev-ref --symbolic-full-name @{upstream} | cut -d / -f 2-)}"
  DIR="$(git rev-parse --show-prefix)"
  FILE=${1:-.}
  ADDRESS="$REMOTE/-/$(echo "console.log(require('path').join('tree', '$BRANCH', '$DIR', '$FILE'))" | node)"
  echo $ADDRESS
  xdg-open $ADDRESS
}

function git_current_branch() {
  local ref
  ref=$(git symbolic-ref --quiet HEAD 2> /dev/null)
  local ret=$?
  if [[ $ret != 0 ]]; then
    [[ $ret == 128 ]] && return  # no git repo.
    ref=$(git rev-parse --short HEAD 2> /dev/null) || return
  fi
  echo ${ref#refs/heads/}
}
