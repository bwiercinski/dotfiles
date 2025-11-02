HISTSIZE=50000              # How many lines of history to keep in memory
HISTFILE=$XDG_CACHE_HOME/zsh_history     # Where to save history to disk
SAVEHIST=50000              # Number of history entries to save to disk
#HISTDUP=erase              # Erase duplicates in the history file
setopt    appendhistory     # Append history to the history file (no overwriting)
setopt    sharehistory      # Share history across terminals
setopt    incappendhistory  # Immediately append to the history file, not just when a term is killed
setopt    auto_cd           # If a command is issued that can’t be executed as a normal command, and the command is the name of a directory, perform the cd command to that directory.
# setopt    globdots          # GLOBDOTS lets files beginning with a . be matched without explicitly specifying the dot
