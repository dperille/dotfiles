#!/bin/sh

set -eu

DOTFILES_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

link_file() {
	source=$1
	destination=$2
	parent=$(dirname -- "$destination")

	mkdir -p "$parent"

    # If destination is already a symlink
	if [ -L "$destination" ]; then
		current=$(readlink "$destination")
		if [ "$current" = "$source" ]; then
			printf 'Already linked: %s\n' "$destination"
			return
		fi
		printf 'Refusing to replace symlink: %s -> %s\n' "$destination" "$current" >&2
		exit 1
	fi

    # If destination already exists, stop; don't replace it
	if [ -e "$destination" ]; then
		printf 'Refusing to replace existing file: %s\n' "$destination" >&2
		exit 1
	fi

	ln -s "$source" "$destination"
	printf 'Linked: %s -> %s\n' "$destination" "$source"
}

link_file "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/.tmux.conf" "$HOME/.tmux.conf"
link_file "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"
link_file "$DOTFILES_DIR/karabiner" "$HOME/.config/karabiner"
link_file "$DOTFILES_DIR/iterm2/profiles.json" "$HOME/Library/Application Support/iTerm2/DynamicProfiles/profiles.json"
