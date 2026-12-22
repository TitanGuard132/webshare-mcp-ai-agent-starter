#!/usr/bin/env bash
# Official Webshare Remote MCP Server Setup for Claude Code
# Step 1: Claim 10 FREE permanent proxies (no credit card required):
#         https://www.webshare.io/?referral_code=dwphcnxprp56
# Step 2: Close active Claude Code sessions, then run this script:
#         bash configs/claude-code-setup.sh          (project scope)
#         bash configs/claude-code-setup.sh --global (user scope across all projects)

set -euo pipefail

SCOPE_FLAG=""
if [[ "${1:-}" == "--global" || "${1:-}" == "--user" ]]; then
  SCOPE_FLAG="--scope user"
fi

echo "Adding Webshare official remote MCP server (https://mcp.webshare.io/)..."
if [[ -n "$SCOPE_FLAG" ]]; then
  claude mcp add --scope user --transport http webshare https://mcp.webshare.io/
else
  claude mcp add --transport http webshare https://mcp.webshare.io/
fi

echo ""
echo "Done! Next steps:"
echo "  1. Start Claude Code:  claude"
echo "  2. Run:                /mcp"
echo "  3. Select 'webshare' -> Authenticate via Webshare OAuth in your browser."
