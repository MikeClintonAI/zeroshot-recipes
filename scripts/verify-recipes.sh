#!/usr/bin/env bash
# Verifies shell script syntax, live MCP audit_draft pipe, and every lens ID referenced in README.md.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

bash -n "${SCRIPT_DIR}/clipboard-pipe.sh"
bash -n "${SCRIPT_DIR}/mcp-audit.sh"
bash -n "${SCRIPT_DIR}/verify-recipes.sh"
echo "[PASS] bash -n syntax checks passed on all scripts"

MCP_OUT="$(echo "I hope this email finds you well! Let's delve into transformative synergy." | "${SCRIPT_DIR}/mcp-audit.sh")"
echo "${MCP_OUT}" | grep -q '"slopScore"'
echo "[PASS] live mcp-audit.sh returned slopScore from https://api.zeroshot.now/mcp"

# Verify every `-l <lensId>` used in README.md exists in ZeroShot's live public catalog
node -e '
const fs = require("fs");
const readme = fs.readFileSync(process.argv[1], "utf8");
const used = new Set([...readme.matchAll(/\bzs\b[^\n]*?-l\s+([a-z0-9-]+)/g)].map(m => m[1]));
fetch("https://api.zeroshot.now/lenses").then(r => r.json()).then(data => {
  const catalog = new Set((data.lenses || []).map(l => l.lens_id || l.id));
  const missing = [...used].filter(id => !catalog.has(id));
  if (missing.length) {
    console.error("Unknown lens IDs in README.md:", missing);
    process.exit(1);
  }
  console.log(`[PASS] Verified all ${used.size} unique lens IDs in README.md against live /lenses catalog`);
}).catch(err => { console.error(err); process.exit(1); });
' "${ROOT_DIR}/README.md"
