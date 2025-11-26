# Fish aliases from Zaphkiel dotfiles

# Modern replacements
alias ls "eza --icons --group-directories-first -1"
alias cat "bat"
alias grep "rg"
alias find "fd"
alias vim "nvim"

# Directory navigation
alias .. "cd .."
alias ... "cd ../.."
alias .... "cd ../../.."

# Nix build commands
alias snow "nixos-rebuild --sudo --flake ~/nixos#"
alias snowboot "nixos-rebuild --sudo --flake ~/nixos# boot"
alias snowfall "nixos-rebuild --sudo --flake ~/nixos# switch"
alias snowtest "nixos-rebuild --sudo --flake ~/nixos# test"