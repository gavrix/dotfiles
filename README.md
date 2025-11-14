# Dotfiles

My personal configuration files for nvim and tmux.

## What's Included

- **nvim** - Neovim configuration
- **tmux** - Tmux configuration

## Installation

### Fresh Setup (New Machine)

```bash
# Clone the repo
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles

# Run the install script
cd ~/dotfiles
./install.sh
```

### Manual Backup (Existing Machine)

```bash
# Copy your current configs to the repo
./backup.sh
```

## Structure

```
dotfiles/
├── config/
│   └── nvim/          # Neovim config (→ ~/.config/nvim)
├── tmux.conf          # Tmux config (→ ~/.tmux.conf)
├── install.sh         # Symlink script
└── backup.sh          # Backup current configs
```

## How It Works

The `install.sh` script creates symlinks from your home directory to the files in this repo:

- `~/.config/nvim` → `~/dotfiles/config/nvim`
- `~/.tmux.conf` → `~/dotfiles/tmux.conf`

This way, you edit files in the repo and changes are immediately active. Commit and push to sync across machines.

## Notes

- Existing files are backed up to `~/.dotfiles_backup` before symlinking
- Sensitive data (API keys, tokens) should use separate, local-only files
