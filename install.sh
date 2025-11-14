#!/usr/bin/env bash

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Dotfiles directory
DOTFILES_DIR="$HOME/dotfiles"
BACKUP_DIR="$HOME/.dotfiles_backup"

# Create backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

echo -e "${GREEN}Installing dotfiles...${NC}\n"

# Function to create symlink
link_file() {
    local src="$1"
    local dest="$2"

    # Create parent directory if it doesn't exist
    mkdir -p "$(dirname "$dest")"

    # Backup existing file/directory if it exists and is not already a symlink
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        echo -e "${YELLOW}Backing up existing: $dest${NC}"
        mv "$dest" "$BACKUP_DIR/$(basename "$dest").$(date +%Y%m%d_%H%M%S)"
    fi

    # Remove existing symlink if it exists
    if [ -L "$dest" ]; then
        echo -e "${YELLOW}Removing old symlink: $dest${NC}"
        rm "$dest"
    fi

    # Create symlink
    echo -e "${GREEN}Linking: $dest → $src${NC}"
    ln -s "$src" "$dest"
}

# Link nvim config
if [ -d "$DOTFILES_DIR/config/nvim" ]; then
    link_file "$DOTFILES_DIR/config/nvim" "$HOME/.config/nvim"
fi

# Link tmux config
if [ -f "$DOTFILES_DIR/tmux.conf" ]; then
    link_file "$DOTFILES_DIR/tmux.conf" "$HOME/.tmux.conf"
fi

echo -e "\n${GREEN}✓ Dotfiles installed successfully!${NC}"

if [ "$(ls -A $BACKUP_DIR 2>/dev/null)" ]; then
    echo -e "${YELLOW}⚠ Backups saved to: $BACKUP_DIR${NC}"
fi
