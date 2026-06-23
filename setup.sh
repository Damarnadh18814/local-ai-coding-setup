#!/bin/bash
# ponytail: Local AI Coding Setup - Instant alternative to Claude Code
# ~100 lines total
# Usage: curl -sL https://raw.githubusercontent.com/.../setup.sh | sh

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log() { echo -e "${GREEN}✓${NC} $1"; }
warn() { echo -e "${YELLOW}!${NC} $1"; }
err() { echo -e "${RED}✗${NC} $1" >&2; }

detect_os() {
  case "$(uname -s)" in
    Darwin*) echo "macos";;
    Linux*) echo "linux";;
    *) err "Unsupported OS"; exit 1;;
  esac
}

check_ollama() {
  if command -v ollama &> /dev/null; then
    log "Ollama already installed: $(ollama --version 2>&1 | head -1)"
    return 0
  else
    return 1
  fi
}

install_ollama() {
  warn "Installing Ollama..."
  curl -fsSL https://ollama.ai/install.sh | sh
  log "Ollama installed"
}

install_codex() {
  warn "Installing OpenAI Codex CLI..."
  case "$(detect_os)" in
    macos)
      curl -sL https://github.com/openai/codex-cli/releases/latest/download/codex-cli-darwin -o /usr/local/bin/codex
      chmod +x /usr/local/bin/codex
      ;;
    linux)
      curl -sL https://github.com/openai/codex-cli/releases/latest/download/codex-cli-linux -o /usr/local/bin/codex
      chmod +x /usr/local/bin/codex
      ;;
  esac
  log "Codex CLI installed (openai.com/codex)"
}

pull_models() {
  warn "Pulling recommended model (qwen2.5-coder, ~4GB)..."
  ollama pull qwen2.5-coder 2>/dev/null || warn "Could not pull model. Run: ollama pull qwen2.5-coder"
  log "Models ready"
}

main() {
  echo ""
  echo "🤖 Local AI Coding Setup"
  echo "========================"
  echo "Alternative to Claude Code after getting banned"
  echo ""
  
  # Check for Ollama
  if ! check_ollama; then
    read -p "Install Ollama? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
      install_ollama
    else
      warn "Skipping Ollama install. Get it at: ollama.ai"
    fi
  else
    read -p "Pull recommended coding model (4GB)? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
      pull_models
    fi
  fi
  
  # Install Codex CLI as alternative
  read -p "Install OpenAI Codex CLI? (y/n) " -n 1 -r
  echo
  if [[ $REPLY =~ ^[Yy]$ ]]; then
    install_codex
  fi
  
  echo ""
  log "Setup complete!"
  echo ""
  echo "Quick start:"
  echo "  • Ollama:   ollama serve &"
  echo "  • Codex:    codex hello"
  echo "  • Review:   npx codereview-ollama <file>"
  echo ""
  echo "For help: https://github.com/Damarnadh18814/local-ai-coding-setup"
  echo ""
}

main "$@"