# 🌸 Sahith's Hyprland Dotfiles

A clean, pywal-powered Hyprland setup on Arch Linux.

---

## ⚡ Install (one command)

```bash
git clone https://github.com/yourusername/dotfiles-sahith.git ~/dotfiles-sahith
cd ~/dotfiles-sahith && ./install.sh
```

The script will:
- Install all packages via `yay`
- Set zsh as default shell
- Install Zinit + TPM
- **Backup** any existing configs to `~/.dotfiles-backup-<timestamp>/`
- **Symlink** everything into `~/` using `stow`
- Enable SDDM + Docker

---

## 📁 Structure (mirrors `~/` exactly)

```
dotfiles-sahith/             ← mirrors your home directory
├── install.sh               ← run this on a fresh Arch install
├── README.md
├── .zshrc                   → ~/.zshrc
├── .tmux.conf               → ~/.tmux.conf
└── .config/
    ├── hypr/                → ~/.config/hypr/
    │   ├── hyprland.conf
    │   ├── hyprlock.conf
    │   └── conf/
    │       ├── monitors.conf
    │       ├── programs.conf
    │       ├── autostart.conf
    │       ├── environment.conf
    │       ├── input.conf
    │       ├── appearance.conf
    │       ├── animation.conf
    │       ├── layout.conf
    │       ├── misc.conf
    │       ├── keybinding.conf
    │       ├── windowrule.conf
    │       └── workspaces.conf
    ├── waybar/              → ~/.config/waybar/
    │   ├── config
    │   ├── style.css
    │   └── scripts/center.py
    ├── rofi/                → ~/.config/rofi/
    │   └── config.rasi
    ├── swaync/              → ~/.config/swaync/
    │   ├── config.json
    │   └── style.css
    ├── wlogout/             → ~/.config/wlogout/
    │   ├── layout
    │   ├── style.css
    │   └── icons/
    ├── ohmyposh/            → ~/.config/ohmyposh/
    │   ├── sahith.omp.json
    │   └── sahith.omp.template.json
    ├── fastfetch/           → ~/.config/fastfetch/
    │   ├── config.jsonc
    │   └── dragon.txt
    ├── ghostty/             → ~/.config/ghostty/
    │   ├── config
    │   └── themes/catppuccin-mocha
    ├── btop/                → ~/.config/btop/
    │   └── btop.conf
    ├── cava/                → ~/.config/cava/
    │   ├── config
    │   └── shaders/
    ├── colors/              → ~/.config/colors/
    │   ├── colors.rasi      (shared vars for rofi)
    │   └── colors.css       (shared vars for waybar/wlogout)
    ├── gtk-3.0/             → ~/.config/gtk-3.0/
    │   ├── settings.ini
    │   ├── gtk.css
    │   └── assets/
    ├── nvim/                → ~/.config/nvim/
    │   ├── init.lua
    │   └── lua/
    └── sahith/              → ~/.config/sahith/
        ├── app_launcher.sh
        ├── clipboard_launcher.sh
        ├── emoji_launcher.sh
        ├── wallpaper_select.sh
        ├── wallpaper_random.sh
        ├── wallpaper_effects.sh
        ├── wal-omp.sh
        ├── gtkthemes.sh
        ├── key_hints.sh
        └── setcursor.sh
```

> `stow` reads this structure and creates symlinks in `~/` that match exactly.
> Edit files in `~/dotfiles-sahith/` and changes reflect immediately everywhere.

---

## 🎨 Theming

Uses **pywal** to pull colors from your wallpaper and apply them to:
- Waybar, Rofi, Wlogout (via `colors.css` / `colors.rasi`)
- Oh-My-Posh prompt (via `wal-omp.sh`)
- FZF (dynamic vars in `.zshrc`)

```
Super + W          → pick wallpaper → updates all colors
Super + Shift + W  → random wallpaper → updates all colors
```

---

## ⌨️ Keybinds

| Keys | Action |
|---|---|
| `Super + Space` | Terminal (Ghostty) |
| `Alt + Space` | App launcher (Rofi) |
| `Super + E` | File manager (Nemo) |
| `Super + B` | Browser (Brave) |
| `Super + Q` | Close window |
| `Super + F` | Toggle floating |
| `Super + M` | Fullscreen |
| `Super + L` | Lock screen (Hyprlock) |
| `Super + W` | Wallpaper picker |
| `Super + Shift + W` | Random wallpaper |
| `Super + V` | Clipboard history |
| `Super + .` | Emoji picker |
| `Super + Shift + S` | Screenshot region |
| `Super + H` | Key hints |
| `Super + 1–0` | Switch workspace |
| `Super + Shift + 1–0` | Move window to workspace |

---

## 🔧 Post-install

1. Add wallpapers to `~/Pictures/Wallpapers/`
2. Reboot → select **Hyprland** from SDDM
3. `Super+W` to pick wallpaper and generate colors
4. In tmux: `Ctrl+z` then `I` to install plugins
5. New zsh session → zinit auto-installs plugins
