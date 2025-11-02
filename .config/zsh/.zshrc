# If not running interactively, don't do anything
[[ $- != *i* ]] && return

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

### End of Zinit's installer chunk

. "$ZDOTDIR/key-bindings.zsh"
. "$ZDOTDIR/aliases.zsh"
. "$ZDOTDIR/exports.zsh"

# Copied from https://zdharma-continuum.github.io/zinit/wiki/LS_COLORS-explanation/
zinit ice atclone"dircolors -b LS_COLORS > clrs.zsh" \
    atpull'%atclone' pick"clrs.zsh" nocompile'!' \
    atload'zstyle ":completion:*" list-colors “${(s.:.)LS_COLORS}”'
zinit light trapd00r/LS_COLORS
# End of copied

zinit add-fpath "$XDG_DATA_HOME/scalacli/completions/zsh"
zicompinit

zinit light-mode for \
    OMZL::directories.zsh \
    OMZL::completion.zsh

zinit wait lucid light-mode for \
    Aloxaf/fzf-tab \
    zdharma/fast-syntax-highlighting \
    arzzen/calc.plugin.zsh \
    OMZL::grep.zsh \
    OMZP::git \
    OMZP::dnf \
    OMZP::docker-compose/docker-compose.plugin.zsh \
    OMZP::terraform/terraform.plugin.zsh \
    zdharma-continuum/history-search-multi-word \
    gradle/gradle-completion

zinit wait lucid light-mode for \
    atload"_zsh_autosuggest_start" \
        zsh-users/zsh-autosuggestions \
    blockf atpull'zinit creinstall -q .' \
        zsh-users/zsh-completions

zinit ice as"completion"
zinit snippet OMZP::dnf/_dnf5

zinit wait lucid atload'. "$ZDOTDIR/completions.zsh"' for z-shell/0

zinit id-as"rustup-completion" atclone"rustup completions zsh > _rustup &&              zi creinstall rustup-completion" atpull"%atclone" run-atpull light-mode for z-shell/0
zinit id-as"cargo-completion"  atclone"rustup completions zsh cargo > _cargo &&         zi creinstall cargo-completion"  atpull"%atclone" run-atpull light-mode for z-shell/0
zinit id-as"docker-completion" atclone"docker completion zsh > _docker &&               zi creinstall docker-completion" atpull"%atclone" run-atpull light-mode for z-shell/0
# zinit id-as"deno-completion"   atclone"deno completions zsh > _deno &&                  zi creinstall deno-completion"   atpull"%atclone" run-atpull light-mode for z-shell/0

zinit ice as"command" from"gh-r" \
          atclone"./starship init zsh > init.zsh; ./starship completions zsh > _starship" \
          atpull"%atclone" src"init.zsh"
zinit light starship/starship
