export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

export AWS_SHARED_CREDENTIALS_FILE="$XDG_CONFIG_HOME"/aws/credentials
export AWS_CONFIG_FILE="$XDG_CONFIG_HOME"/aws/config
export AWS_ACCESS_KEY_ID=dummy
export AWS_SECRET_KEY=dummy
export AWS_SECRET_ACCESS_KEY=dummy
export DOCKER_CONFIG="$XDG_CONFIG_HOME"/docker
export GRADLE_USER_HOME="$XDG_DATA_HOME"/gradle
export WGETRC="$XDG_CONFIG_HOME/wgetrc"
export LESSHISTFILE="-"
export CARGO_HOME="$XDG_DATA_HOME"/cargo
export RUSTUP_HOME="$XDG_DATA_HOME"/rustup
export PSQL_HISTORY="$XDG_STATE_HOME/psql_history"
export PARALLEL_HOME="$XDG_CONFIG_HOME"/parallel
export PGPASSFILE="$XDG_CONFIG_HOME/pg/pgpass"

export PATH="$PATH:$HOME/.local/bin"
# export PATH="$PATH:$HOME/.bloop"
export PATH="$PATH:$XDG_DATA_HOME/coursier/bin"
export PATH="$PATH:$XDG_DATA_HOME/JetBrains/Toolbox/scripts"
export PATH="$PATH:$XDG_DATA_HOME/cargo/bin"
export PATH="$PATH:$XDG_CACHE_HOME/scalacli/local-repo/bin/scala-cli"

export JAVA_HOME=/usr/lib/jvm/java-21-openjdk
export BC_ENV_ARGS="$HOME/.config/bc"
export TERMINAL=alacritty
#export DOCKER_HOST="unix://$XDG_RUNTIME_DIR/docker.sock"

source "$ZDOTDIR/exports-confidential.zsh"
