# Nashiru's Dotfiles

Personal configuration files for my Arch Linux setup.

## 🚀 Current Setup

### Core Components
- **Shell**: [Fish](https://fishshell.com/) with custom theme switching
- **Terminal**: [Kitty](https://sw.kovidgoyal.net/kitty/) with Rose Pine theme
- **Window Manager**: [Niri](https://github.com/YaLTeR/niri) for modern Wayland experience
- **File Manager**: [Yazi](https://yazi-rs.github.io/) with custom keybindings

### Desktop Environment
- **Shell**: Quickshell with [DankMaterialShell](https://github.com/l4startz/DankMaterialShell) by l4startz
- **Status Bar**: Built-in DMS status bar
- **Theme**: Rose Pine color scheme across applications

## 📁 What's Included

```
.config/
├── fish/          # Fish shell configuration with aliases and functions
├── kitty/         # Terminal emulator settings and themes
├── yazi/          # File manager configuration and keymaps
└── niri/          # Window manager layout and keybindings
```

## 🛠️ Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/nashiru/nashiru.git ~/nashiru
   cd ~/nashiru
   ```

2. Create symbolic links:
   ```bash
   # Fish shell
   ln -s ~/nashiru/.config/fish ~/.config/fish

   # Kitty terminal
   ln -s ~/nashiru/.config/kitty ~/.config/kitty

   # Yazi file manager
   ln -s ~/nashiru/.config/yazi ~/.config/yazi

   # Niri window manager
   ln -s ~/nashiru/.config/niri ~/.config/niri
   ```

3. Install required dependencies (Arch Linux):
   ```bash
   sudo pacman -S fish kitty yazi niri
   ```

4. For the complete desktop experience:
   - Install [Quickshell](https://github.com/l4startz/Quickshell)
   - Install [DankMaterialShell](https://github.com/l4startz/DankMaterialShell)

## 🎨 Features

### Fish Shell
- Custom aliases for common commands
- Environment variables for development (Flutter, Android)
- Rose Pine theme integration
- Auto-completion enhancements

### Kitty Terminal
- Semi-transparent background with blur
- Rose Pine color scheme
- Custom font rendering
- Keyboard shortcuts for productivity

### Yazi File Manager
- Vim-like keybindings
- Image preview support
- Custom theme matching system setup
- Integrated with system clipboard

### Niri Window Manager
- Modern Wayland compositor
- Tiling and floating window support
- Custom keybindings for workflow
- Multi-monitor support

## 🤝 Credits

- [DankMaterialShell](https://github.com/l4startz/DankMaterialShell) - Amazing Quickshell setup by l4startz
- [Rose Pine](https://rosepinetheme.com/) - Beautiful color scheme used throughout

## 📝 Notes

- This is a personal setup, optimized for my workflow
- Feel free to adapt configurations to your needs
- Some paths may need adjustment for your system
- Always backup your existing configs before installing new ones

---

*Maintained with ❤️ by [nashiru](https://github.com/nashiru)*