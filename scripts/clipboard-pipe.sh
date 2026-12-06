#!/usr/bin/env bash
# Cross-platform clipboard pipe for ZeroShot (`zs`) across macOS, Wayland, X11, and WSL.
# Usage: ./scripts/clipboard-pipe.sh [lens_id] [extra zs flags...]
# Example: ./scripts/clipboard-pipe.sh diplomat
# Example: ./scripts/clipboard-pipe.sh polish --local --model llama3.2

set -euo pipefail

LENS="${1:-polish}"
if [[ $# -gt 0 ]]; then
  shift
fi

read_clipboard() {
  if command -v pbpaste >/dev/null 2>&1; then
    pbpaste
  elif command -v wl-paste >/dev/null 2>&1; then
    wl-paste --no-newline
  elif command -v xclip >/dev/null 2>&1; then
    xclip -selection clipboard -o
  elif command -v powershell.exe >/dev/null 2>&1; then
    powershell.exe -NoProfile -Command "Get-Clipboard -Raw" | tr -d '\r'
  else
    echo "No supported clipboard reader found (pbpaste, wl-paste, xclip, powershell.exe)." >&2
    exit 1
  fi
}

write_clipboard() {
  if command -v pbcopy >/dev/null 2>&1; then
    pbcopy
  elif command -v wl-copy >/dev/null 2>&1; then
    wl-copy
  elif command -v xclip >/dev/null 2>&1; then
    xclip -selection clipboard -i
  elif command -v clip.exe >/dev/null 2>&1; then
    clip.exe
  else
    echo "No supported clipboard writer found (pbcopy, wl-copy, xclip, clip.exe)." >&2
    exit 1
  fi
}

INPUT="$(read_clipboard)"
if [ -z "${INPUT}" ]; then
  echo "Clipboard is empty; nothing changed." >&2
  exit 1
fi
OUTPUT="$(printf '%s' "${INPUT}" | zs -l "${LENS}" "$@")"
if [ -z "${OUTPUT}" ]; then
  echo "ZeroShot returned empty output; original clipboard preserved." >&2
  exit 1
fi
printf '%s' "${OUTPUT}" | write_clipboard
echo "Clipboard rewritten via ZeroShot lens '${LENS}'." >&2
