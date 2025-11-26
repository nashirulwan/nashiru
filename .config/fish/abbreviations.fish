# Fish abbreviations from Zaphkiel dotfiles

# Nix-related abbreviations
abbr -a snw "nixos-rebuild --sudo --flake ~/nixos#"
abbr -a nsh "nix shell nixpkgs#"
abbr -a nrn "nix run nixpkgs#"
abbr -a nuf "env NIXPKGS_ALLOW_UNFREE=1 nix % --impure"

# Git abbreviations
abbr -a gaa "git add --all"
abbr -a ga "git add"
abbr -a gc "git commit"
abbr -a gcm "git commit -m"
abbr -a gca "git commit --amend"
abbr -a gcp "git cherry-pick"
abbr -a grs "git restore --staged"
abbr -a grsa "git restore --staged ."
abbr -a gr "git restore"
abbr -a gra "git restore ."
abbr -a gs "git status"
abbr -a gd "git diff"
abbr -a gdw "git diff --word-diff"
abbr -a gds "git diff --staged"
abbr -a gdh "git diff HEAD~1"
abbr -a glg "git log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(auto)%d%C(reset)' --all"
abbr -a gl "git log"

# Systemctl abbreviations
abbr -a sy "systemctl"
abbr -a sya "systemctl start"
abbr -a syo "systemctl stop"
abbr -a syr "systemctl restart"
abbr -a sys "systemctl status"
abbr -a su "systemctl --user"
abbr -a sua "systemctl --user start"
abbr -a suo "systemctl --user stop"
abbr -a sur "systemctl --user restart"
abbr -a sus "systemctl --user status"

# Miscellaneous abbreviations
abbr -a qsp "qs -p ."
abbr -a lse "eza --icons --group-directories-first -1"

# System management abbreviations (Chinese)
abbr -a 更新 "sudo pacman -Syu"
abbr -a 安装 "sudo pacman -S"
abbr -a 搜索 "pacman -Ss"
abbr -a 删除 "sudo pacman -Rns"