# PROJECT SPEC: local-ai-coding-setup

## Architecture

```
local-ai-coding-setup/
├── setup.sh              # Main installer script (~80 lines)
├── README.md             # User docs + monetization
└── .gitignore
```

## Data Flow

```
User runs: curl -sL https://raw.githubusercontent.com/.../setup.sh | sh

1. Detect OS (macOS/Linux)
2. Check for Ollama, install if missing
3. Pull recommended local models
4. Offer to install OpenCode or Codex CLI
5. Create alias for easy access
6. Print success + next steps
```

## MVP Features (~80 lines shell script)

1. **Auto-detect OS** — macOS + Linux support
2. **Install Ollama** — If not present
3. **Pull models** — codellama, qwen2.5-coder (or skip for speed)
4. **Install alternatives** — OpenCode (open-source Claude Code alternative)
5. **Create shortcuts** — `ai-review`, `ai-edit` aliases

## Test Cases

1. ✅ macOS → installs correctly
2. ✅ Linux → installs correctly  
3. ✅ Ollama already running → skips install
4. ✅ User cancels mid-install → clean partial state

## Monetization

**Free**: Base setup script  
**Paid** ($9): Pre-configured scripts with custom prompts + video tutorial

Revenue path: Gumroad + GitHub Sponsors

## Build Estimate

- **Time**: 30 minutes
- **Lines**: ~80 (shell script, under 200)
- **Dependencies**: curl, sh