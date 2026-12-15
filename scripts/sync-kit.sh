#!/usr/bin/env bash
# Downloads the agent team (subagents, skills, hooks, routines) from the CM Command Centre and installs it here.
# The Claude environment's proxy adds your agent token to the request; this script never sees it.
set -uo pipefail
dir="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/.." && pwd)}"
if [ -z "${CM_URL:-}" ]; then
  echo "Setup mode: CM_URL is not set in this Claude environment, so no agent team was installed. To set one up, follow SETUP.md."
  exit 0
fi
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
code="$(curl -sS -o "$tmp" -w '%{http_code}' "${CM_URL%/}/api/kit")" || code="000"
if [ "$code" != "200" ]; then
  case "$code" in
    401) why="the dashboard refused the agent token. Check the network secret for this host, or create a new token in Settings, Agent team" ;;
    000) why="the dashboard could not be reached. Check that network access allows its host" ;;
    *) why="the dashboard answered HTTP $code" ;;
  esac
  echo "Agent kit not installed: $why. Tools stay blocked until it is."
  exit 1
fi
bash "$tmp" "$dir"
