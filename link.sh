#!/usr/bin/env sh
# Link dotfiles into ~/.config
set -eu

DOTFILES="${DOTFILES:-$HOME/github/dotfiles}"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"

mkdir -p "$CONFIG"

link_path() {
  src="$1"
  dest="$2"

  if [ ! -e "$src" ]; then
    echo "skip: missing $src"
    return 1
  fi

  rm -rf "$dest"
  ln -sfn "$src" "$dest"
  echo "$dest -> $(readlink -f "$dest")"
}

link_path "$DOTFILES/.config/nvim" "$CONFIG/nvim"
link_path "$DOTFILES/.config/herdr" "$CONFIG/herdr"
link_path "$DOTFILES/.config/starship.toml" "$CONFIG/starship.toml"

echo ""
echo "Starship config: $CONFIG/starship.toml"
echo "Reload shell: exec bash  (or exec zsh)"
