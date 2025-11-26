# Fish shell configuration from Zaphkiel dotfiles
# Adapted for Arch Linux with custom theme switching

# Path setup
set -gx PATH $HOME/.local/bin $HOME/.npm-global/bin $PATH

# DISPLAY for X11 applications
set -gx DISPLAY :0

# Flutter and Android development
set -gx ANDROID_HOME $HOME/Android/Sdk
set -gx ANDROID_SDK_ROOT $ANDROID_HOME
set -gx PATH $ANDROID_HOME/emulator $ANDROID_HOME/cmdline-tools/latest/bin $ANDROID_HOME/platform-tools $ANDROID_HOME/build-tools/34.0.0 $PATH


# Initial setup
if status is-interactive

    # Set up Rose Pine theme if available
    if fish_config theme choose "Rosé Pine" 2>/dev/null
        echo "Rosé Pine theme loaded"
    end

    # Configure prompt settings
    set -U fish_prompt_pwd_dir_length 0
    set -g fish_color_search_match --background=50453a
    set -g fish_pager_color_background normal
    set -g fish_pager_color_selected_background --background=403830

    # fzf colors (Rosé Pine theme)
    set -Ux FZF_DEFAULT_OPTS '--color=fg:#908caa,bg:-1,hl:#ebbcba,fg+:#e0def4,bg+:#26233a,hl+:#ebbcba,border:#403d52,header:#31748f,gutter:#191724,spinner:#f6c177,info:#9ccfd8,pointer:#c4a7e7,marker:#eb6f92,prompt:#908caa'

    # Cursor and greeting
    set fish_cursor_insert line blink
    set fish_greeting

    # Vi-style key bindings
    fish_vi_key_bindings

    # Hydro prompt configuration
    set -g hydro_symbol_start
    set -U hydro_symbol_git_dirty "*"
    set -U fish_prompt_pwd_dir_length 0

    # Disable vi mode prompt indicator
    function fish_mode_prompt; end

    # Custom key bindings
    function fish_user_key_bindings
        # Alt-C: cd to directory with fzf
        if type -q fzf
            bind --mode insert alt-c 'cd; and fzf --height 40% --layout=reverse --border --prompt="cd " --preview="ls -la {}" | read -l result; and cd $result; commandline -f repaint'
        end

        # Alt-F: fzf file widget
        if type -q fzf
            bind --mode insert alt-f 'fzf-file-widget'
        end
    end

    # Utility functions
    function store_path -a package_name
        which $package_name 2> /dev/null | path resolve | read -l package_path
        if test -n "$package_path"
            echo (path dirname $package_path | path dirname)
        end
    end

    end

# Git abbreviations
abbr -a gaa 'git add --all'
abbr -a ga 'git add'
abbr -a gc 'git commit'
abbr -a gcm 'git commit -m'
abbr -a gca 'git commit --amend'
abbr -a gcp 'git cherry-pick'
abbr -a grs 'git restore --staged'
abbr -a grsa 'git restore --staged .'
abbr -a gr 'git restore'
abbr -a gra 'git restore .'
abbr -a gs 'git status'
abbr -a gd 'git diff'
abbr -a gdw 'git diff --word-diff'
abbr -a gds 'git diff --staged'
abbr -a gdh 'git diff HEAD~1'
abbr -a glg 'git log --graph --abbrev-commit --decorate --format=format:"%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(auto)%d%C(reset)" --all'
abbr -a gl 'git log'

# Systemctl abbreviations
abbr -a sy 'systemctl'
abbr -a sya 'systemctl start'
abbr -a syo 'systemctl stop'
abbr -a syr 'systemctl restart'
abbr -a sys 'systemctl status'

# User systemctl abbreviations
abbr -a su 'systemctl --user'
abbr -a sua 'systemctl --user start'
abbr -a suo 'systemctl --user stop'
abbr -a sur 'systemctl --user restart'
abbr -a sus 'systemctl --user status'

# Miscellaneous abbreviations
abbr -a lse 'eza --icons --group-directories-first -1'

# Aliases
alias ls 'eza --icons --group-directories-first -1'

# Pacman abbreviations for Arch Linux
abbr -a pacs 'sudo pacman -S'
abbr -a pacss 'pacman -Ss'
abbr -a pacr 'sudo pacman -R'
abbr -a pacu 'sudo pacman -Syu'
abbr -a yays 'yay -S'
abbr -a yayss 'yay -Ss'
abbr -a yayr 'yay -R'

# Initialize productivity tools
if type -q zoxide
    zoxide init fish | source
end

if type -q direnv
    direnv hook fish | source
end

alias y="yazi-session"
set -gx TERMINAL kitty
set -gx PATH /usr/lib/flutter/bin $PATH
set -gx PATH /usr/lib/flutter/bin $PATH
