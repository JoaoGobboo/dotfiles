#!/usr/bin/env bash
# Symlink dotfiles into $HOME. Backs up existing files to *.bak.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    mv "$dst" "$dst.bak"
    echo "backup: $dst -> $dst.bak"
  fi
  ln -sfn "$src" "$dst"
  echo "linked: $dst -> $src"
}

link "$DOTFILES/zsh/.zshrc"              "$HOME/.zshrc"
link "$DOTFILES/git/.gitconfig"          "$HOME/.gitconfig"
link "$DOTFILES/tmux/.tmux.conf"         "$HOME/.tmux.conf"
link "$DOTFILES/nvim/init.vim"           "$HOME/.config/nvim/init.vim"
link "$DOTFILES/harness/claude/settings.json"    "$HOME/.claude/settings.json"
link "$DOTFILES/harness/claude/mcp.json"         "$HOME/.claude/mcp.json"
link "$DOTFILES/harness/codex/config.toml"       "$HOME/.codex/config.toml"
link "$DOTFILES/harness/opencode/opencode.json"  "$HOME/.config/opencode/opencode.json"
link "$DOTFILES/harness/opencode/opencode.jsonc" "$HOME/.config/opencode/opencode.jsonc"

echo
echo "Done. Don't forget to export secrets in ~/.zshrc.local (gitignored):"
echo "  export FIRECRAWL_API_KEY=..."
echo "  export N8N_MCP_TOKEN=..."
