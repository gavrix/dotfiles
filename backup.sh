#!/usr/bin/env bash

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Dotfiles directory
DOTFILES_DIR="$HOME/dotfiles"

echo -e "${GREEN}Backing up configs to dotfiles repo...${NC}\n"

# Function to copy file/directory
copy_config() {
    local src="$1"
    local dest="$2"

    if [ -e "$src" ] && [ ! -L "$src" ]; then
        echo -e "${GREEN}Copying: $src → $dest${NC}"
        mkdir -p "$(dirname "$dest")"
        cp -r "$src" "$dest"
    else
        echo -e "${YELLOW}Skipping: $src (not found or is a symlink)${NC}"
    fi
}

# Backup nvim config
copy_config "$HOME/.config/nvim" "$DOTFILES_DIR/config/nvim"

# Backup tmux config
copy_config "$HOME/.tmux.conf" "$DOTFILES_DIR/tmux.conf"

echo -e "\n${GREEN}✓ Backup complete!${NC}"
echo -e "${YELLOW}Next steps:${NC}"
echo -e "  cd ~/dotfiles"
echo -e "  git add ."
echo -e "  git commit -m \"Update configs\""
echo -e "  git push"
