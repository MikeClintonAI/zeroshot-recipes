#!/usr/bin/env bash
# Free zero-auth AI-slop & tone-risk audit via ZeroShot Streamable HTTP MCP (2026-07-28).
# Usage: echo "I hope this email finds you well! Let's delve into synergy." | ./scripts/mcp-audit.sh

set -euo pipefail

INPUT="$(cat)"
if [[ -z "${INPUT}" ]]; then
  echo "Usage: echo \"draft text\" | $0" >&2
  exit 2
fi

PAYLOAD="$(python3 -c 'import json,sys; print(json.dumps({
  "jsonrpc":"2.0",
  "id":1,
  "method":"tools/call",
  "params":{
    "name":"audit_draft",
    "arguments":{"text": sys.stdin.read().strip(), "channel":"email"},
    "_meta":{
      "io.modelcontextprotocol/protocolVersion":"2026-07-28",
      "io.modelcontextprotocol/clientCapabilities":{},
      "io.modelcontextprotocol/clientInfo":{"name":"zeroshot-recipes","version":"1.0.0"}
    }
  }
}))' <<< "${INPUT}")"

curl -fsS https://api.zeroshot.now/mcp \
  -X POST \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -H 'MCP-Protocol-Version: 2026-07-28' \
  -H 'Mcp-Method: tools/call' \
  -H 'Mcp-Name: audit_draft' \
  -d "${PAYLOAD}"
