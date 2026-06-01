#!/usr/bin/env bash
# anystyle-artifact — cross-agent installer
#
# Installs the skill into the directories read by Claude Code, OpenAI Codex,
# OpenClaw, Cursor, Gemini CLI, and other Agent Skills–compatible agents.
#
# One-line install:
#   curl -fsSL https://raw.githubusercontent.com/xbo89/anystyle-artifact/main/install.sh | bash
#
# Or clone and run locally:
#   git clone https://github.com/xbo89/anystyle-artifact && ./anystyle-artifact/install.sh

set -euo pipefail

SKILL_NAME="anystyle-artifact"
REPO_URL="https://github.com/xbo89/anystyle-artifact.git"

# --- locate source: a local clone, or fetch a fresh copy ----------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || true)"
SRC=""
CLEANUP=""
if [[ -n "${SCRIPT_DIR}" && -f "${SCRIPT_DIR}/SKILL.md" ]]; then
  SRC="${SCRIPT_DIR}"                       # running from inside a clone
else
  if ! command -v git >/dev/null 2>&1; then
    echo "✗ git is required to fetch the skill. Install git or clone the repo manually." >&2
    exit 1
  fi
  TMP="$(mktemp -d)"
  CLEANUP="${TMP}"
  echo "→ Fetching ${SKILL_NAME} …"
  git clone --depth 1 "${REPO_URL}" "${TMP}/${SKILL_NAME}" >/dev/null 2>&1
  SRC="${TMP}/${SKILL_NAME}"
fi

# --- choose install targets ---------------------------------------------------
# ~/.agents/skills is the shared cross-agent location (Codex, OpenClaw, Cursor,
# Gemini CLI, …). ~/.claude/skills is Claude Code's location.
TARGETS=(
  "${HOME}/.agents/skills/${SKILL_NAME}"
  "${HOME}/.claude/skills/${SKILL_NAME}"
)
# OpenClaw's managed global dir, only if it already exists
[[ -d "${HOME}/.openclaw" ]] && TARGETS+=("${HOME}/.openclaw/skills/${SKILL_NAME}")

copy_skill() {
  local dest="$1"
  mkdir -p "$(dirname "${dest}")"
  rm -rf "${dest}"
  if command -v rsync >/dev/null 2>&1; then
    rsync -a --exclude '.git' --exclude 'install.sh' --exclude '.DS_Store' "${SRC}/" "${dest}/"
  else
    mkdir -p "${dest}"
    ( cd "${SRC}" && cp -R . "${dest}" )
    rm -rf "${dest}/.git" "${dest}/install.sh"
  fi
}

echo "→ Installing ${SKILL_NAME} …"
for t in "${TARGETS[@]}"; do
  copy_skill "${t}"
  echo "   ✓ ${t}"
done

[[ -n "${CLEANUP}" ]] && rm -rf "${CLEANUP}"

cat <<'DONE'

✅ anystyle-artifact installed.

Invoke it:
  • Claude Code  — /anystyle-artifact   (or just describe the artifact you want)
  • Codex        — restart Codex, then $anystyle-artifact   (or let it auto-select)
  • OpenClaw     — openclaw skills verify anystyle-artifact
  • Others       — installed under ~/.agents/skills/anystyle-artifact

Try: "make a calm OG card announcing our launch"
DONE
