#!/bin/bash
# Dotfiles install script — runs automatically when a Codespace is created
# Copies Copilot agents to the VS Code user prompts directory

PROMPTS_DIR="${HOME}/.vscode-remote/data/User/prompts"
mkdir -p "${PROMPTS_DIR}"

# Copy all agent files
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
for agent in "${SCRIPT_DIR}/agents"/*.agent.md; do
  if [ -f "$agent" ]; then
    cp "$agent" "${PROMPTS_DIR}/"
    echo "Installed $(basename "$agent")"
  fi
done

echo "✅ Copilot agents installed to ${PROMPTS_DIR}"
