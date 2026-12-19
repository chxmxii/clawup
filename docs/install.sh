#!/usr/bin/env bash
# glowup installer
#   curl -fsSL https://chxmxii.github.io/glowup/install.sh | bash
# Arguments go straight to `glowup install`:
#   curl -fsSL https://chxmxii.github.io/glowup/install.sh | bash -s -- --theme nord --minimal -y
# Mirror: https://raw.githubusercontent.com/chxmxii/glowup/main/docs/install.sh   GLOWUP_REF=<tag> pins a version.
set -eu

main() {   # wrapped, so a half-downloaded installer never runs half its steps
  local repo=${GLOWUP_REPO:-chxmxii/glowup} ref=${GLOWUP_REF:-main} tmp url
  url="https://raw.githubusercontent.com/$repo/$ref/glowup.sh"
  tmp=$(mktemp -d 2>/dev/null || mktemp -d -t glowup)
  trap "rm -rf '$tmp'" EXIT   # expanded now: tmp is local and gone when the trap runs
  printf '\033[38;2;215;119;87m✦\033[0m glowup  fetching %s\n' "$url"
  if command -v curl >/dev/null 2>&1; then curl -fsSL "$url" -o "$tmp/glowup.sh"
  elif command -v wget >/dev/null 2>&1; then wget -qO "$tmp/glowup.sh" "$url"
  else echo "glowup: install needs curl or wget" >&2; return 1; fi
  bash -n "$tmp/glowup.sh" || { echo "glowup: the download is incomplete, try again" >&2; return 1; }
  chmod +x "$tmp/glowup.sh"
  # piped into bash, stdin is this script: hand the keyboard back for the theme picker and prompts
  if [ -t 0 ] || ! (: </dev/tty) 2>/dev/null; then bash "$tmp/glowup.sh" install "$@"
  else bash "$tmp/glowup.sh" install "$@" </dev/tty; fi
}

main "$@"
