#!/bin/bash
# ─────────────────────────────────────────────────────────────────────────────
# Sahith's Hyprland Dotfiles — Install Script
# Recreates the exact same setup on a fresh Arch Linux install
# Usage: git clone <repo> ~/dotfiles-sahith && cd ~/dotfiles-sahith && ./install.sh
# ─────────────────────────────────────────────────────────────────────────────
set -uo pipefail

# ── Colors ───────────────────────────────────────────────────────────────────
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'
BLUE='\033[0;34m'; PURPLE='\033[0;35m'; CYAN='\033[0;36m'
BOLD='\033[1m'; RESET='\033[0m'

info()    { echo -e "${BLUE}${BOLD}[INFO]${RESET}  $*"; }
success() { echo -e "${GREEN}${BOLD}[ OK ]${RESET}  $*"; }
warn()    { echo -e "${YELLOW}${BOLD}[WARN]${RESET}  $*"; }
error()   { echo -e "${RED}${BOLD}[ERR ]${RESET}  $*"; }
step()    { echo -e "\n${PURPLE}${BOLD}━━━━━━  $*  ━━━━━━${RESET}"; }

# ── Step runner: runs a function, prints pass/fail, always continues ──────────
FAILED_STEPS=()
run_step() {
    local name="$1"
    local fn="$2"
    step "$name"
    if $fn; then
        success "Step complete: $name"
    else
        error "Step FAILED: $name — continuing anyway"
        FAILED_STEPS+=("$name")
    fi
}

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ─────────────────────────────────────────────────────────────────────────────
# STEP 1 — yay (AUR helper)
# ─────────────────────────────────────────────────────────────────────────────
step "AUR Helper — yay"
if ! command -v yay &>/dev/null; then
    info "Installing yay..."
    sudo pacman -S --needed --noconfirm git base-devel
    rm -rf /tmp/yay-install
    git clone https://aur.archlinux.org/yay.git /tmp/yay-install
    (cd /tmp/yay-install && makepkg -si --noconfirm)
    rm -rf /tmp/yay-install
    success "yay installed"
else
    success "yay already present — skipping"
fi

# ─────────────────────────────────────────────────────────────────────────────
# STEP 2 — Install all packages
# Pacman packages are installed via pacman; AUR-only packages via yay.
# Already-installed packages are skipped automatically via --needed.
# ─────────────────────────────────────────────────────────────────────────────
step "Installing packages"

# ── Official-repo packages (installed via pacman) ────────────────────────────
PACMAN_PACKAGES=(
    # ── Wayland / Hyprland ───────────────────────────────────────────────────
    hyprland
    hyprlock
    xdg-desktop-portal-hyprland
    xdg-desktop-portal-gtk
    xdg-desktop-portal

    # ── Display manager ──────────────────────────────────────────────────────
    sddm

    # ── Bar / Notifications / Launcher ───────────────────────────────────────
    waybar
    swaync
    rofi
    rofi-emoji

    # ── Wallpaper + theming ──────────────────────────────────────────────────
    swww
    python-pywal
    libvips                       # needed by wallpaper_effects.sh (vipsthumbnail)

    # ── Terminal + Multiplexer ───────────────────────────────────────────────
    ghostty
    tmux

    # ── Shell ────────────────────────────────────────────────────────────────
    zsh
    zsh-syntax-highlighting

    # ── CLI essentials ───────────────────────────────────────────────────────
    fzf
    fd
    bat
    eza
    ripgrep
    zoxide
    stow
    thefuck
    jq
    wget
    curl
    unzip
    7zip

    # ── Clipboard / media / system ───────────────────────────────────────────
    cliphist
    wl-clipboard
    brightnessctl
    playerctl
    blueman
    network-manager-applet
    pavucontrol

    # ── Audio (pipewire stack) ───────────────────────────────────────────────
    pipewire
    pipewire-pulse
    wireplumber

    # ── Fetch / fun ──────────────────────────────────────────────────────────
    fastfetch
    cbonsai
    cava
    btop

    # ── Fonts ────────────────────────────────────────────────────────────────
    ttf-jetbrains-mono-nerd
    noto-fonts
    noto-fonts-emoji

    # ── GTK / Qt theming tools ───────────────────────────────────────────────
    nwg-look
    qt5ct
    qt6ct

    # ── Input method ─────────────────────────────────────────────────────────
    fcitx5
    fcitx5-gtk
    fcitx5-qt
    fcitx5-configtool

    # ── Editor ───────────────────────────────────────────────────────────────
    neovim

    # ── File manager ─────────────────────────────────────────────────────────
    nemo

    # ── Dev / tools ──────────────────────────────────────────────────────────
    python
    python-pip
    git
    docker
    docker-compose

    # ── Misc system ──────────────────────────────────────────────────────────
    polkit-kde-agent
    xdg-user-dirs
)

# ── AUR-only packages (installed via yay) ────────────────────────────────────
AUR_PACKAGES=(
    hyprshot                      # AUR screenshot tool for Hyprland
    sddm-sugar-candy-git          # SDDM theme (AUR)
    wlogout                       # Wayland logout menu (AUR)
    oh-my-posh                    # Prompt theme engine (AUR)
    pokemon-colorscripts-git      # Pokémon color scripts (AUR)
    adw-gtk-theme                 # adw-gtk3-dark GTK theme (AUR)
    whitesur-icon-theme           # WhiteSur-dark icons (AUR)
    apple_cursor                  # macOS cursor (AUR)
    brave-bin                     # Brave browser (AUR)
)

# ── Helper: filter out already-installed packages ────────────────────────────
filter_installed() {
    local -a to_install=()
    for pkg in "$@"; do
        if pacman -Q "$pkg" &>/dev/null; then
            success "Already installed, skipping: $pkg"
        else
            to_install+=("$pkg")
        fi
    done
    echo "${to_install[@]}"
}

# ── Install pacman packages ───────────────────────────────────────────────────
info "Checking ${#PACMAN_PACKAGES[@]} pacman packages..."
PACMAN_TO_INSTALL=( $(filter_installed "${PACMAN_PACKAGES[@]}") )
if [ ${#PACMAN_TO_INSTALL[@]} -gt 0 ]; then
    info "Installing ${#PACMAN_TO_INSTALL[@]} pacman packages..."
    sudo pacman -S --needed --noconfirm "${PACMAN_TO_INSTALL[@]}" || warn "Some pacman packages may have failed — check above"
else
    success "All pacman packages already installed"
fi

# ── Install AUR packages ──────────────────────────────────────────────────────
info "Checking ${#AUR_PACKAGES[@]} AUR packages..."
AUR_TO_INSTALL=( $(filter_installed "${AUR_PACKAGES[@]}") )
if [ ${#AUR_TO_INSTALL[@]} -gt 0 ]; then
    info "Installing ${#AUR_TO_INSTALL[@]} AUR packages via yay..."
    yay -S --needed --noconfirm "${AUR_TO_INSTALL[@]}" || warn "Some AUR packages may have failed — check above"
else
    success "All AUR packages already installed"
fi

success "Package installation complete"

# ─────────────────────────────────────────────────────────────────────────────
# STEP 3 — Default shell → ZSH
# ─────────────────────────────────────────────────────────────────────────────
step "Default shell → ZSH"
if [ "$SHELL" != "/bin/zsh" ]; then
    chsh -s /bin/zsh
    success "Shell changed to zsh (takes effect on next login)"
else
    success "ZSH already default"
fi

# ─────────────────────────────────────────────────────────────────────────────
# STEP 4 — Zinit (ZSH plugin manager)
# ─────────────────────────────────────────────────────────────────────────────
step "Zinit — ZSH plugin manager"
ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"
if [ ! -d "$ZINIT_HOME" ]; then
    mkdir -p "$(dirname "$ZINIT_HOME")"
    git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
    success "Zinit installed"
else
    success "Zinit already installed"
fi

# ─────────────────────────────────────────────────────────────────────────────
# STEP 5 — TPM (Tmux Plugin Manager)
# ─────────────────────────────────────────────────────────────────────────────
step "TPM — Tmux Plugin Manager"
TPM_DIR="$HOME/.tmux/plugins/tpm"
if [ ! -d "$TPM_DIR" ]; then
    git clone https://github.com/tmux-plugins/tpm "$TPM_DIR"
    success "TPM installed"
else
    success "TPM already installed"
fi

# ─────────────────────────────────────────────────────────────────────────────
# STEP 6 — Create all home directories
# ─────────────────────────────────────────────────────────────────────────────
step "Creating home directories"

HOME_DIRS=(
    Pictures/Wallpapers
    Pictures/Screenshots
    Videos
    Music
    Documents
    Downloads
    Projects
    .local/bin
    .local/share
    .local/share/zinit
    .tmux/plugins
    .cache/wal
    .cache/swww
    .icons/default
)

for d in "${HOME_DIRS[@]}"; do
    mkdir -p "$HOME/$d"
done
success "All home directories created"

# ─────────────────────────────────────────────────────────────────────────────
# STEP 7 — Backup existing configs
# ─────────────────────────────────────────────────────────────────────────────
step "Backing up existing configs"
BACKUP="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP"

backup() {
    local p="$HOME/$1"
    if [[ -e "$p" && ! -L "$p" ]]; then
        mkdir -p "$BACKUP/$(dirname "$1")"
        mv "$p" "$BACKUP/$1"
        warn "Backed up ~/$1"
    fi
}

backup ".zshrc"
backup ".tmux.conf"
for d in hypr waybar rofi swaync wlogout ohmyposh fastfetch ghostty btop cava sahith colors gtk-3.0 gtk-4.0 nvim; do
    backup ".config/$d"
done

success "Backup saved → $BACKUP"

# ─────────────────────────────────────────────────────────────────────────────
# STEP 8 — Symlink dotfiles with stow
#
# The dotfiles folder mirrors ~/ exactly:
#   dotfiles-sahith/.zshrc              → ~/.zshrc
#   dotfiles-sahith/.tmux.conf          → ~/.tmux.conf
#   dotfiles-sahith/.config/hypr/       → ~/.config/hypr/
#   dotfiles-sahith/Pictures/Wallpapers → ~/Pictures/Wallpapers/
#   ... and so on for everything
# ─────────────────────────────────────────────────────────────────────────────
step "Symlinking dotfiles → ~ (stow)"
cd "$DOTFILES"
if stow --target="$HOME" --restow . 2>/dev/null; then
    success "stow done — all configs symlinked"
else
    warn "stow had conflicts — falling back to manual symlinks"
    _link() {
        local src="$DOTFILES/$1" dst="$HOME/$1"
        mkdir -p "$(dirname "$dst")"
        ln -sf "$src" "$dst"
        success "Linked ~/$1"
    }
    _link ".zshrc"
    _link ".tmux.conf"
    _link ".config/hypr"
    _link ".config/waybar"
    _link ".config/rofi"
    _link ".config/swaync"
    _link ".config/wlogout"
    _link ".config/ohmyposh"
    _link ".config/fastfetch"
    _link ".config/ghostty"
    _link ".config/btop"
    _link ".config/cava"
    _link ".config/sahith"
    _link ".config/colors"
    _link ".config/gtk-3.0"
    _link ".config/gtk-4.0"
    _link ".config/nvim"
    _link "Pictures/Wallpapers"
    _link ".local/bin/newlook"
fi

# ─────────────────────────────────────────────────────────────────────────────
# STEP 9 — Make all scripts executable
# ─────────────────────────────────────────────────────────────────────────────
step "Permissions"
chmod +x "$HOME/.config/sahith/"*.sh
chmod +x "$HOME/.local/bin/newlook"
success "Scripts are executable"

# ─────────────────────────────────────────────────────────────────────────────
# STEP 10 — Cursor theme
# Sets macOS cursor as default for both user and system
# ─────────────────────────────────────────────────────────────────────────────
step "Cursor theme"
mkdir -p "$HOME/.icons/default"
cat > "$HOME/.icons/default/index.theme" << 'EOF'
[icon theme]
Inherits=macOS
EOF
sudo mkdir -p /usr/share/icons/default
sudo cp "$HOME/.icons/default/index.theme" /usr/share/icons/default/index.theme
success "macOS cursor set"

# ─────────────────────────────────────────────────────────────────────────────
# STEP 11 — GTK theme (adw-gtk3-dark + WhiteSur-dark icons)
# Applied via gsettings so it works in all GTK apps under Hyprland
# ─────────────────────────────────────────────────────────────────────────────
step "GTK theme"
if command -v gsettings &>/dev/null; then
    gsettings set org.gnome.desktop.interface color-scheme    'prefer-dark'
    gsettings set org.gnome.desktop.interface gtk-theme       'adw-gtk3-dark'
    gsettings set org.gnome.desktop.interface icon-theme      'WhiteSur-dark'
    gsettings set org.gnome.desktop.interface cursor-theme    'macOS'
    gsettings set org.gnome.desktop.interface font-name       'Adwaita Sans 12'
    gsettings set org.gnome.desktop.interface monospace-font-name 'JetBrainsMono Nerd Font 12'
    success "GTK theme applied"
else
    warn "gsettings not found — GTK theme will be applied on first login via gtkthemes.sh"
fi

# ─────────────────────────────────────────────────────────────────────────────
# STEP 12 — SDDM theme (sugar-candy)
# ─────────────────────────────────────────────────────────────────────────────
step "SDDM — sugar-candy theme"
sudo mkdir -p /etc/sddm.conf.d
cat << 'EOF' | sudo tee /etc/sddm.conf.d/theme.conf > /dev/null
[Theme]
Current=sugar-candy
EOF
success "SDDM set to sugar-candy"

# ─────────────────────────────────────────────────────────────────────────────
# STEP 13 — Enable system services
# ─────────────────────────────────────────────────────────────────────────────
step "Enabling system services"

# SDDM
if ! systemctl is-enabled sddm &>/dev/null; then
    sudo systemctl enable sddm
    success "SDDM enabled"
else
    success "SDDM already enabled"
fi

# Pipewire / Wireplumber (user services)
systemctl --user enable --now pipewire.socket     2>/dev/null && success "pipewire.socket enabled" || true
systemctl --user enable --now pipewire-pulse.socket 2>/dev/null && success "pipewire-pulse.socket enabled" || true
systemctl --user enable --now wireplumber.service 2>/dev/null && success "wireplumber enabled" || true

# Syncthing (if installed)
if command -v syncthing &>/dev/null; then
    systemctl --user enable --now syncthing.service 2>/dev/null && success "syncthing enabled" || true
fi

# Docker
if ! groups "$USER" | grep -q docker; then
    sudo usermod -aG docker "$USER"
    success "Added $USER to docker group (logout to apply)"
else
    success "Already in docker group"
fi

# ─────────────────────────────────────────────────────────────────────────────
# STEP 14 — XDG user dirs
# ─────────────────────────────────────────────────────────────────────────────
step "XDG user dirs"
xdg-user-dirs-update 2>/dev/null && success "XDG user dirs updated" || true

# ─────────────────────────────────────────────────────────────────────────────
# STEP 15 — Set a wallpaper + generate initial pywal colors
# ─────────────────────────────────────────────────────────────────────────────
step "Initial wallpaper + pywal colors"
WALL_DIR="$HOME/Pictures/Wallpapers"
FIRST_WALL=$(find "$WALL_DIR" -type f \( -name "*.jpg" -o -name "*.jpeg" -o -name "*.png" \) | head -n 1)

if [ -n "$FIRST_WALL" ]; then
    # Generate pywal colors (no display needed, just generates the cache files)
    wal -i "$FIRST_WALL" -n --cols16 --saturate 0.9 2>/dev/null && success "pywal colors generated from: $(basename "$FIRST_WALL")" || warn "pywal failed — run 'Super+W' after login to set wallpaper"
    # Copy wallpaper to swww cache so hyprlock has a background
    mkdir -p "$HOME/.cache/swww"
    cp "$FIRST_WALL" "$HOME/.cache/swww/normal.png" 2>/dev/null || true
    success "Wallpaper set: $(basename "$FIRST_WALL")"
else
    warn "No wallpapers found in ~/Pictures/Wallpapers/ — press Super+W after login"
fi

# ─────────────────────────────────────────────────────────────────────────────
# DONE
# ─────────────────────────────────────────────────────────────────────────────
echo -e "
${GREEN}${BOLD}
╔══════════════════════════════════════════════════════╗
║   🌸  Sahith's Hyprland setup installed!             ║
║   Everything is exactly as it was.                   ║
╚══════════════════════════════════════════════════════╝
${RESET}
${BOLD}What was set up:${RESET}
  ${GREEN}✓${RESET} All packages installed (hyprland, waybar, rofi, ghostty, nvim...)
  ${GREEN}✓${RESET} ZSH set as default shell + Zinit plugin manager
  ${GREEN}✓${RESET} Tmux + TPM (catppuccin theme)
  ${GREEN}✓${RESET} All configs symlinked via stow (~/.config, ~/.zshrc, ~/.tmux.conf...)
  ${GREEN}✓${RESET} Wallpapers in ~/Pictures/Wallpapers/
  ${GREEN}✓${RESET} GTK theme: adw-gtk3-dark | Icons: WhiteSur-dark | Cursor: macOS
  ${GREEN}✓${RESET} SDDM with sugar-candy theme
  ${GREEN}✓${RESET} Pipewire audio stack enabled
  ${GREEN}✓${RESET} pywal colors generated from first wallpaper

${BOLD}Next steps after reboot:${RESET}
  ${CYAN}1.${RESET} ${BOLD}Reboot${RESET} → select Hyprland from SDDM
  ${CYAN}2.${RESET} Press ${BOLD}Super+W${RESET} to pick a wallpaper and sync all colors
  ${CYAN}3.${RESET} In tmux, press ${BOLD}Ctrl+z then I${RESET} to install tmux plugins
  ${CYAN}4.${RESET} Open a new terminal — zinit will auto-install zsh plugins on first run

${BOLD}Key bindings:${RESET}
  ${BOLD}Super+Space${RESET}      Terminal (Ghostty)
  ${BOLD}Alt+Space${RESET}        App launcher (Rofi)
  ${BOLD}Super+W${RESET}          Wallpaper picker (sets pywal colors too)
  ${BOLD}Super+Shift+W${RESET}    Random wallpaper
  ${BOLD}Super+V${RESET}          Clipboard history
  ${BOLD}Super+.${RESET}          Emoji picker
  ${BOLD}Super+Shift+S${RESET}    Screenshot (region → ~/Pictures/Screenshots/)
  ${BOLD}Super+L${RESET}          Lock screen (Hyprlock)
  ${BOLD}Super+H${RESET}          Show all keybinds
"
