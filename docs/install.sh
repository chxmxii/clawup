#!/usr/bin/env bash
# clawup installer
#   curl -fsSL https://chxmxii.github.io/clawup/install.sh | bash
# Arguments go straight to `cup install`:
#   curl -fsSL https://chxmxii.github.io/clawup/install.sh | bash -s -- --theme nord --minimal -y
# Mirror: https://raw.githubusercontent.com/chxmxii/clawup/main/docs/install.sh   CLAWUP_REF=<tag> pins a version.
set -eu

main() {   # wrapped, so a half-downloaded installer never runs half its steps
  local repo=${CLAWUP_REPO:-chxmxii/clawup} ref=${CLAWUP_REF:-main} tmp url
  url="https://raw.githubusercontent.com/$repo/$ref/clawup.sh"
  tmp=$(mktemp -d 2>/dev/null || mktemp -d -t clawup)
  trap "rm -rf '$tmp'" EXIT   # expanded now: tmp is local and gone when the trap runs
  printf '\033[38;2;215;119;87m✦\033[0m clawup  fetching %s\n' "$url"
  if command -v curl >/dev/null 2>&1; then curl -fsSL "$url" -o "$tmp/clawup.sh"
  elif command -v wget >/dev/null 2>&1; then wget -qO "$tmp/clawup.sh" "$url"
  else echo "clawup: install needs curl or wget" >&2; return 1; fi
  bash -n "$tmp/clawup.sh" || { echo "clawup: the download is incomplete, try again" >&2; return 1; }
  chmod +x "$tmp/clawup.sh"
  # piped into bash, stdin is this script: hand the keyboard back for the theme picker and prompts
  if [ -t 0 ] || ! (: </dev/tty) 2>/dev/null; then bash "$tmp/clawup.sh" install "$@"
  else bash "$tmp/clawup.sh" install "$@" </dev/tty; fi
}

main "$@"
