# Matugen integration for Fish shell
# This sets up dynamic theming based on wallpaper

# Function to run matugen and reload configurations
function matugen-reload
    if test (count $argv) -eq 0
        # Use default wallpaper if none specified
        set wallpaper ~/Pictures/wallpapers/current.jpg
    else
        set wallpaper $argv[1]
    end

    # Generate colors from wallpaper
    matugen -t image $wallpaper --json hex > ~/.config/kurukurubar/colors.json

    # Apply colors to Mango
    if test -f ~/.config/matugen/templates/mango-colors.conf
        matugen -t image $wallpaper --config ~/.config/matugen/config.toml
    end

    # Reload Mango configuration
    if pgrep -x mango > /dev/null
        mmsg -d reload_config
    end

    echo "✨ Matugen colors applied and reloaded!"
end

# Function to set wallpaper and generate colors
function set-wallpaper
    if test (count $argv) -eq 0
        echo "Usage: set-wallpaper <path-to-image>"
        return 1
    end

    set wallpaper $argv[1]

    # Copy wallpaper to current location
    cp $wallpaper ~/Pictures/wallpapers/current.jpg

    # Generate and apply colors
    matugen-reload ~/Pictures/wallpapers/current.jpg

    echo "🖼️ Wallpaper set to: $wallpaper"
    echo "🎨 Colors generated and applied"
end

# If matugen color file exists, source it
if test -f ~/.config/kurukurubar/colors.json
    # JSON parsing for colors (requires jq)
    if command -v jq >/dev/null
        set -l colors (cat ~/.config/kurukurubar/colors.json | jq -r '.colors // {}')

        # You can use these colors in your prompt or other configurations
        # Example: set -U fish_color_normal (echo $colors | jq -r '.background.default.hex')
    end
end