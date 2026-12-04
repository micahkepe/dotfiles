############################################################
#
#     ███████╗██╗███████╗██╗  ██╗
#     ██╔════╝██║██╔════╝██║  ██║
#     █████╗  ██║███████╗███████║
#     ██╔══╝  ██║╚════██║██╔══██║
#     ██║     ██║███████║██║  ██║
#     ╚═╝     ╚═╝╚══════╝╚═╝  ╚═╝
#
############################################################

# PATH
set -gx PATH \
    $HOME/go/bin \
    $HOME/.cargo/bin \
    $HOME/.local/bin \
    $HOME/.nix-profile/bin \
    $PATH

fish_add_path --global --move /opt/homebrew/bin /Library/TeX/texbin

# SNACKS.NVIM
set -gx SNACKS_GHOSTTY true

# ALIASES
alias gs="git status --short"
alias ga="git add"
alias gap="git add --patch"
alias gi="git init"
alias gc="git commit"
alias gl="git log"
alias gcl="git clone"
alias gp="git push"
alias gu="git pull"
alias gd="git diff"
alias gr="git restore"
alias gf="git fetch"
alias gco="git checkout"
alias gb="git branch"

alias ssh="ghostty +ssh --"

# `rm` -> `trash` (macOS), if available
if type -q trash
  alias rm="trash"
end

alias ta="tmux attach"

alias brave="open -a 'Brave Browser'"
alias chrome="open -a 'Google Chrome'"
alias firefox="open -a 'Firefox'"

alias c="clear"

# FZF.FISH KEY BINDING CHANGES
# - change variables search to Ctrl-Alt-v
fzf_configure_bindings --variables=\e\cv

# SET DEFAULT EDITOR
set -gx EDITOR nvim

# USE NEOVIM FOR MAN PAGES
export MANPAGER='nvim +Man!'

# Prompt (cached init; regenerates when starship binary updates)
if status is-interactive; and set -l starship_bin (command -s starship)
    set -l cache $__fish_cache_dir/starship_init.fish
    if not test -f $cache; or test $starship_bin -nt $cache
        mkdir -p (path dirname $cache)
        $starship_bin init fish --print-full-init >$cache
    end
    source $cache
end

# Show color for ANSI color escapes
export LESS='-R'

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# Haskell
set -q GHCUP_INSTALL_BASE_PREFIX[1]; or set GHCUP_INSTALL_BASE_PREFIX $HOME ; set -gx PATH $HOME/.cabal/bin $HOME/.ghcup/bin $PATH # ghcup-env

# WASM
set -gx WASMTIME_HOME "$HOME/.wasmtime"
string match -r ".wasmtime" "$PATH" > /dev/null; or set -gx PATH "$WASMTIME_HOME/bin" $PATH

# BEGIN opam configuration
test -r "$HOME.opam/opam-init/init.fish" && source "$HOME.opam/opam-init/init.fish" > /dev/null 2> /dev/null; or true
# END opam configuration
