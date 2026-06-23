# local-ai-coding-setup

> One-command setup for local AI coding — alternative to Claude Code after getting banned

## Why This?

Got banned from Claude Code? Anthropic? This script sets you up with local alternatives in minutes:

- **Ollama** — Local LLM runtime (no cloud, no ban risk)
- **OpenCode** — Open-source Claude Code alternative
- **codereview-ollama** — Your existing CLI for code review

## Quick Install

```bash
curl -sL https://raw.githubusercontent.com/Damarnadh18814/local-ai-coding-setup/main/setup.sh | sh
```

Or clone and run manually:

```bash
git clone https://github.com/Damarnadh18814/local-ai-coding-setup
cd local-ai-coding-setup
chmod +x setup.sh
./setup.sh
```

## What It Does

1. Detects your OS (macOS/Linux)
2. Installs Ollama (if not present)
3. Installs OpenCode CLI
4. Creates helpful shortcuts

## Manual Setup (If You Prefer)

```bash
# Install Ollama
curl -fsSL https://ollama.ai/install.sh | sh
ollama pull qwen2.5-coder

# Install OpenCode
brew install opencodeai/tap/opencode  # macOS
# or
curl -sL https://github.com/opencodeai/opencode/releases/latest/download/opencode_linux_amd64 -o /usr/local/bin/opencode

# Code review with your existing CLI
npx codereview-ollama src/index.js
```

## The Problem This Solves

| Issue | Solution |
|-------|----------|
| Claude Code banned you | Use local Ollama — can't be banned |
| API costs add up | Local = free forever |
| Privacy concerns | Code never leaves your machine |
| Internet offline | Local models work offline |

## Alternatives to Consider

- **Codex CLI** — `pip install codex-cli`
- **Claude Code** (if unbanned) — official Anthropic tool
- **Cursor** — AI-powered IDE

## Monetization

**Free**: Base setup script  
**Pro** ($9): Premium scripts + custom prompts + video tutorial

Support this project → [GitHub Sponsors](https://github.com/sponsors/Damarnadh18814)

## License

MIT