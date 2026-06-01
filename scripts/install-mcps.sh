#!/usr/bin/env bash
# Optional MCP servers that pair well with the anystyle-artifact skill.
# Nothing is installed automatically. Read the comments, run the lines you want.
#
# Usage:
#   chmod +x scripts/install-mcps.sh
#   # then copy-paste a line below, or run the whole file after uncommenting.
#
# All commands assume the Claude Code CLI is on your PATH.

set -e

echo "Optional MCP servers for anystyle-artifact"
echo "------------------------------------------"
echo "Read the comments in this file and run the lines you want."
echo

# -----------------------------------------------------------------------------
# 1. chrome-devtools-mcp — local browser preview, screenshots, perf + a11y audit
# -----------------------------------------------------------------------------
# Useful for: previewing the artifact, taking screenshots, running Lighthouse.
# You may already have this installed (check `claude mcp list`).
#
# claude mcp add chrome-devtools npx chrome-devtools-mcp


# -----------------------------------------------------------------------------
# 2. context7 — official + community docs for the libraries in lib-catalog.md
# -----------------------------------------------------------------------------
# Required for keeping lib API knowledge current. Already widely installed.
#
# claude mcp add context7 npx @upstash/context7-mcp@latest


# -----------------------------------------------------------------------------
# 3. mobbin-mcp — UI inspiration search (style references beyond reference-images/)
# -----------------------------------------------------------------------------
# Useful when the brief is unusual and you want to broaden the style search.
# Repo: https://github.com/pdcolandrea/mobbin-mcp
#
# claude mcp add mobbin npx -y mobbin-mcp


# -----------------------------------------------------------------------------
# 4. ShaderToy MCP — pull shader snippets for fullscreen-background lever
# -----------------------------------------------------------------------------
# Repo: https://github.com/wilsonchenghy/ShaderToy-MCP
# Lets you fetch GLSL shaders for use with three.js / OGL backgrounds.
#
# claude mcp add shadertoy npx -y shadertoy-mcp


# -----------------------------------------------------------------------------
# 5. Unsplash MCP — pull real product / lifestyle / ambient photography
# -----------------------------------------------------------------------------
# Useful when the artifact needs a real photo (product mock, hero background,
# texture, environment) instead of a hand-drawn CSS/SVG abstraction.
# Unsplash license is free for commercial use with attribution; see workflow.md
# stage 3 § "Real imagery" for the boundary (demo / concept / lookbook OK;
# client-facing campaign photos must use the customer's own product image).
#
# Requires an Unsplash API access key — register at https://unsplash.com/developers
# and export UNSPLASH_ACCESS_KEY=... before launching the MCP.
#
# Reference implementation: https://github.com/hellokaton/unsplash-mcp-server
#
# claude mcp add unsplash -e UNSPLASH_ACCESS_KEY=$UNSPLASH_ACCESS_KEY -- npx -y unsplash-mcp-server


# -----------------------------------------------------------------------------
# 6. Pexels MCP — alternative free stock photography (CC0 / no-attribution)
# -----------------------------------------------------------------------------
# Use when you want the cleanest license story (no attribution required).
# Catalog is smaller and more "stock-y" than Unsplash but commercially safer.
#
# Requires a Pexels API key — register at https://www.pexels.com/api/.
#
# claude mcp add pexels -e PEXELS_API_KEY=$PEXELS_API_KEY -- npx -y pexels-mcp


# -----------------------------------------------------------------------------
# Skipped on purpose: Pinterest
# -----------------------------------------------------------------------------
# Pinterest deprecated its public content API for most use cases. Community
# "Pinterest MCPs" rely on scraping (brittle) and the pinned content's
# licensing is inherited from the source site — too risky for anything the
# user might publish. Use Unsplash + Pexels + the curation feeds in
# inspiration-catalog.md § 1 instead.


# -----------------------------------------------------------------------------
# 7. (Future) google-fonts-skill
# -----------------------------------------------------------------------------
# Not an MCP but a skill: https://github.com/sliday/google-fonts-skill
# Helps pick + load a Google Font that suits the brief.
#
# (Install via the skill mechanism for your CLI; see the skill's README.)

echo "Nothing installed. Open the script in an editor and uncomment what you need."
