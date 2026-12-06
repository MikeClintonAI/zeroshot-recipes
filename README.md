<!-- zeroshot-brand-header:start -->
<div align="center">
  <a href="https://zeroshot.now">
    <img src="https://zeroshot.now/logo-512.png" alt="Zero Shot" width="88" height="88" />
  </a>
  <h1>ZeroShot CLI & MCP Shell Pipe Recipes (25 Tested One-Liners)</h1>
  <p>
    <a href="https://zeroshot.now"><img src="https://api.zeroshot.now/badge/lenses.svg" alt="Zero Shot 996 Lenses" /></a>
    <a href="https://zeroshot.now/demo"><img src="https://img.shields.io/badge/Try_Live_Demo-zeroshot.now-00e5ff?style=flat&labelColor=0b0f17" alt="Try Live Demo" /></a>
    <a href="https://api.zeroshot.now/mcp"><img src="https://img.shields.io/badge/MCP-Streamable_HTTP-ff2bd6?style=flat&labelColor=0b0f17" alt="Zero Shot MCP" /></a>
  </p>
  <p>
    <a href="https://zeroshot.now"><strong>zeroshot.now</strong></a> ·
    <a href="https://zeroshot.now/demo">Live Demo</a> ·
    <a href="https://zeroshot.now/lenses">996 Lenses</a> ·
    <a href="https://zeroshot.now/setup">Setup</a> ·
    <a href="https://zeroshot.now/agents">MCP &amp; Agents</a>
  </p>
  <p>
    <a href="https://zeroshot.now">
      <img src="https://zeroshot.now/og-zeroshot.png" alt="Zero Shot — Transform text anywhere with one hotkey (Alt+Shift+Z)" width="760" />
    </a>
  </p>
</div>
<!-- zeroshot-brand-header:end -->

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Lenses](https://img.shields.io/badge/Lenses-996%20Verified-00d4aa)](https://zeroshot.now/lenses)
[![MCP](https://img.shields.io/badge/MCP-https%3A%2F%2Fapi.zeroshot.now%2Fmcp-6366f1)](https://api.zeroshot.now/mcp)

25 copy-pasteable Unix pipe recipes for turning raw diffs, rough notes, harsh code reviews, and bloated emails into crisp prose directly from your terminal, clipboard, Vim/Neovim, or `$0` local Ollama.

## Install `zs` CLI (No npm Required)

```bash
curl -fsSL https://zeroshot.now/install.sh | ZEROSHOT_CLI_ONLY=1 sh
```

---

## 1. Git, PR & Release Engineering (Recipes 1–6)

### 1. Turn staged `git diff` into a crisp PR description
```bash
git diff --staged | zs -l pr-description
```

### 2. Draft a Conventional Commit message from staged changes
```bash
git diff --staged | zs -l commit-message
```

### 3. Generate release changelog notes from commits since last tag
```bash
git log "$(git describe --tags --abbrev=0)"..HEAD --oneline | zs -l changelog-entry
```

### 4. Soften a blunt code review comment into constructive feedback
```bash
echo "why did you nest 4 loops here? this is going to OOM prod" | zs -l code-reviewer
```

### 5. Turn a stack trace + rough repro notes into a structured bug report
```bash
cat crash.log | zs -l bug-report
```

### 6. Draft a clean GitHub README from project notes
```bash
cat NOTES.md | zs -l github-readme
```

---

## 2. macOS, Wayland, X11 & Windows WSL Clipboard Pipes (Recipes 7–12)

### 7. macOS: Polish clipboard text and copy result back
```bash
pbpaste | zs -l polish | pbcopy
```

### 8. macOS: De-escalate a tense reply before pasting into Gmail/Slack
```bash
pbpaste | zs -l diplomat | pbcopy
```

### 9. Built-in cross-OS clipboard command (`zs clip`)
```bash
zs clip -l concise
```

### 10. Linux Wayland / Hyprland / Omarchy (`wl-clipboard`)
```bash
wl-paste | zs -l diplomat | wl-copy
```

### 11. Linux X11 (`xclip`)
```bash
xclip -selection clipboard -o | zs -l plainenglish | xclip -selection clipboard -i
```

### 12. Windows WSL (`powershell.exe` + `clip.exe`)
```bash
powershell.exe -NoProfile -Command "Get-Clipboard -Raw" | tr -d '\r' | zs -l polish | clip.exe
```

*(See [`scripts/clipboard-pipe.sh`](scripts/clipboard-pipe.sh) for an auto-detecting wrapper across all four OSes!)*

---

## 3. Vim & Neovim In-Place Buffer Filters (Recipes 13–16)

Select lines in Visual mode (`V`) and run:

### 13. Remove AI slop in place
```vim
:'<,'>!zs -l polish
```

### 14. Cut a bloated paragraph in half without losing numbers or dates
```vim
:'<,'>!zs -l concise
```

### 15. Turn raw meeting notes into structured action items
```vim
:'<,'>!zs -l actionitems
```

### 16. Upgrade a rough LLM prompt with explicit constraints
```vim
:'<,'>!zs -l promptcraft
```

*(Ready-to-source mappings live in [`vim/zeroshot-filters.vim`](vim/zeroshot-filters.vim).)*

---

## 4. `$0` 100% Offline Local Ollama Recipes (Recipes 17–20)

Zero cloud calls, zero API bills, works on airplanes with local [Ollama](https://ollama.com):

### 17. Polish clipboard 100% offline with `llama3.2`
```bash
pbpaste | zs --local --model llama3.2 -l polish | pbcopy
```

### 18. Offline PR description from local `git diff` (keeps proprietary diffs on-device)
```bash
git diff --staged | zs --local --model qwen2.5:7b -l pr-description
```

### 19. Offline diplomatic rewrite of a sensitive HR/legal draft
```bash
cat sensitive-draft.txt | zs --local --model llama3.2 -l diplomat
```

### 20. Set local Ollama as your default mode in `zs`
```bash
zs config set local true && zs config set model llama3.2
```

---

## 5. Free Discovery, Triage & Remote MCP Recipes (Recipes 21–25)

### 21. Let ZeroShot recommend the top lenses for a draft (free, JSON output)
```bash
zs suggest "hey can u send the deck by friday thx" --json
```

### 22. Semantic search across all 996 lenses from the terminal (free)
```bash
zs search "polite boundary for scope creep"
```

### 23. Free zero-auth AI-slop & tone-risk audit via `curl` + MCP (`2026-07-28`)
```bash
echo "I hope this email finds you well! Let's delve into synergy." | ./scripts/mcp-audit.sh
```

### 24. Summarize a long Markdown doc into executive bullets
```bash
cat quarterly-notes.md | zs -l bulletpoints
```

### 25. Turn rough daily notes into a crisp standup update with Personal Voice DNA
```bash
cat today.txt | zs -l standup-update -v "direct, zero corporate jargon, short sentences"
```

---

## Verify Recipes Live

```bash
./scripts/verify-recipes.sh
```

## Links

- All 996 Lenses Explorer: https://github.com/MikeClintonAI/awesome-writing-lenses
- Web Catalog: https://zeroshot.now/lenses
- Remote MCP Server: `https://api.zeroshot.now/mcp`
