# dotfiles

Personal configs for zsh, git, nvim, Claude Code, Codex, and opencode.

## Install

```bash
git clone <repo-url> ~/projects/dotfiles
cd ~/projects/dotfiles
./install.sh
```

The script symlinks each file into its expected location and backs up any existing file as `*.bak`.

## Secrets

Tokens/API keys are referenced as `${VAR_NAME}` placeholders. Export them from an untracked file:

```bash
# ~/.zshrc.local (gitignored)
export FIRECRAWL_API_KEY=...
export N8N_MCP_TOKEN=...
```

And source it from `.zshrc` if not already.

## Layout

| Tool      | Source                          | Target                                  |
|-----------|---------------------------------|-----------------------------------------|
| zsh       | `zsh/.zshrc`                    | `~/.zshrc`                              |
| git       | `git/.gitconfig`                | `~/.gitconfig`                          |
| tmux      | `tmux/.tmux.conf`               | `~/.tmux.conf`                          |
| nvim      | `nvim/init.vim`                 | `~/.config/nvim/init.vim`               |
| claude    | `harness/claude/{settings,mcp}.json` | `~/.claude/`                       |
| codex     | `harness/codex/config.toml`     | `~/.codex/config.toml`                  |
| opencode  | `harness/opencode/opencode.json{,c}` | `~/.config/opencode/`              |
