# ✦ glowup

One script to rebuild and theme a terminal: toolchain, shells, tmux, prompt and Claude Code — all switched together with one command.

![glowup in Rosé Pine: tmux bar with Claude activity badges, starship prompt and the Claude Code status line](docs/hero.svg)

```bash
./glowup.sh                     # pick a theme and install (first run)
glowup theme [name|random]      # switch theme everywhere
glowup claude [name]            # switch only Claude Code (hacker, sakura, glowup-nord …)
glowup mode [name…|all|off]     # Clawd modes: beer, rapper, killer, doomsday, dune, explicit
glowup tools [--check|--list]   # install / audit the toolchain
glowup doctor                   # check setup
glowup uninstall                # remove glowup's changes (backups kept)
```

## Claude Code

- **Custom theme** per palette (~70 colour tokens: prompt, diffs, shimmer, subagents, ultrathink rainbow) — `/theme` lists them all
- **Status line v3** — model · folder (links to the repo) · branch with staged/modified/untracked and ahead/behind · PR link and review state · worktree, agent, output style, vim mode · session name and prompt-cache countdown on the right · heat-gradient context bar with token count · cost, lines changed, session time · 5h/7d usage limits with reset countdown · effort. Adapts to narrow terminals.
- **Clawd stands on your status line** — Claude Code's own mascot, drawn in its real colour and shape on top of the status line (`glowup buddy side` puts him beside it): he blinks and looks around while idle, rotating through a stroll, a dance, jumping jacks, a wave and a cool smoke break in sunglasses (and naps after 5 quiet minutes); while Claude works he marches, runs or skips back and forth (a short track in side mode), blushes, hops and waves when it needs you, jumps for joy with a ♥ when done, plugs in to recharge when context is nearly full, and keels over (greyed out, × eyes) when the 5-hour limit is used up. `glowup buddy off` hides him.
  <table>
  <tr><td align="center"><img src="docs/clawd/working.gif" width="250" alt="working: march · run · skip"><br><sub>working: march · run · skip</sub></td><td align="center"><img src="docs/clawd/waiting.gif" width="250" alt="needs you"><br><sub>needs you</sub></td><td align="center"><img src="docs/clawd/done.gif" width="250" alt="done ♥"><br><sub>done ♥</sub></td></tr>
  <tr><td align="center"><img src="docs/clawd/stroll.gif" width="250" alt="idle: stroll"><br><sub>idle: stroll</sub></td><td align="center"><img src="docs/clawd/dance.gif" width="250" alt="idle: dance"><br><sub>idle: dance</sub></td><td align="center"><img src="docs/clawd/jacks.gif" width="250" alt="idle: jumping jacks"><br><sub>idle: jumping jacks</sub></td></tr>
  <tr><td align="center"><img src="docs/clawd/wave.gif" width="250" alt="idle: wave"><br><sub>idle: wave</sub></td><td align="center"><img src="docs/clawd/smoke.gif" width="250" alt="idle: smoke break 😎"><br><sub>idle: smoke break 😎</sub></td><td align="center"><img src="docs/clawd/nap.gif" width="250" alt="nap after 5 quiet minutes"><br><sub>nap after 5 quiet minutes</sub></td></tr>
  <tr><td align="center"><img src="docs/clawd/recharge.gif" width="250" alt="context almost full: recharging"><br><sub>context ≥ 90%: recharging</sub></td><td align="center"><img src="docs/clawd/dead.gif" width="250" alt="5h limit used up: dead"><br><sub>5h limit used up: dead</sub></td></tr>
  </table>

  <sub>Regenerate with <code>python3 tools/clawd2gif.py</code>.</sub>

- **Clawd modes** — `glowup mode beer dune` (or `all`, `off`; plain `glowup mode` lists them). Enabled modes take turns every 5 minutes; each puts a costume and props on Clawd, gives him his own idle routine and adds its spinner verbs:
  - **beer** — a foamy mug, sips, rosy cheeks, bubbles
  - **rapper** — gold chain, bobs to the beat with ♪ notes, mic drop when Claude is done
  - **killer** — hockey mask, a knife that catches the light, a slow stalk
  - **doomsday** — armour and a cape, a gauntlet whose stones glow in turn, thunder
  - **dune** — blue-in-blue eyes, dunes drifting under his feet, something big surfacing behind him
  - **explicit** — naked behind a `#@$%&` censor bar, swears, uncensored spinner verbs (off unless you enable it)
  <table>
  <tr><td align="center"><img src="docs/clawd/mode-beer.gif" width="250" alt="beer"><br><sub>beer</sub></td><td align="center"><img src="docs/clawd/mode-rapper.gif" width="250" alt="rapper"><br><sub>rapper</sub></td><td align="center"><img src="docs/clawd/mode-killer.gif" width="250" alt="killer"><br><sub>killer</sub></td></tr>
  <tr><td align="center"><img src="docs/clawd/mode-doomsday.gif" width="250" alt="doomsday"><br><sub>doomsday</sub></td><td align="center"><img src="docs/clawd/mode-dune.gif" width="250" alt="dune"><br><sub>dune</sub></td><td align="center"><img src="docs/clawd/mode-explicit.gif" width="250" alt="explicit"><br><sub>explicit</sub></td></tr>
  </table>

  <sub>Regenerate with <code>python3 tools/clawd2gif.py beer rapper killer doomsday dune explicit</code> (on macOS add <code>CLAWD_FONT=/System/Library/Fonts/Menlo.ttc</code>).</sub>

- **[claude-hud](https://github.com/jarrodwatts/claude-hud)** (MIT) — installed as a plugin; its live tool, subagent and todo lines appear under glowup's status line (glowup keeps drawing the model, git, context and limits). Needs Node 22.18+; `CLAUDE_HUD_DISABLE=1` hides it for a session.
- **Live activity in tmux tabs** via Claude Code hooks: `✻` working · `◆` needs you · `✓` done
- **Animated themes** — installs [CodySpooner/ClaudeCodeThemes](https://github.com/CodySpooner/ClaudeCodeThemes) (MIT): **Hacker** (matrix rain + boot banner) from `hacker-terminal`, and **Sakura, Voltage, Royal, Crunch, Xody** from `theme-pack`. Pick them in `/theme`; glowup leaves an animated pick alone when you switch palettes. `glowup plugins` installs them on their own, `--no-plugins` skips them.
- glowup tips in the spinner, extra spinner verbs; tmux `prefix a` / `prefix A` open Claude in a split / window

## Themes

16 palettes, switched everywhere at once with `glowup theme <name>` (or `prefix T` in tmux):

catppuccin-mocha · catppuccin-latte · tokyo-night · dracula · gruvbox · nord · rose-pine · rose-pine-dawn · kanagawa · synthwave · everforest · one-dark · solarized-dark · ayu-mirage · github-dark · monokai-pro

![all glowup themes](docs/themes.svg)

## What it covers

**What it themes:** Claude Code (custom theme, 2-row status line, tips, spinner verbs) · tmux · bash · zsh · fish · starship · git/delta · lazygit · btop · fzf · eza · bat · Windows Terminal (on WSL)

**Toolchain groups** (Fedora-first, other distros get the core set):

| group | what |
|---|---|
| core  | git gh delta jq fzf ripgrep fd bat eza zoxide starship tmux fish neovim, Claude Code |
| cli   | lazygit btop duf ncdu tldr fastfetch age ImageMagick |
| dev   | gcc/clang/lld, Go, Node, podman, postgresql, pipx, rustup (+ Windows targets, cargo-xwin), kickstart.nvim |
| cloud | terraform, aws-cli v2, kubectl, kind, hugo extended |
| net   | ncat, dig, whois, traceroute, tcpdump, strace, lsof, openvpn, ffuf, exegol |
| gui   | webkit2gtk / Tauri build deps, xdotool, Xvfb, NSIS |

Install options: `--theme NAME`, `--tools=core,dev`, `--minimal`, `--plain` (no Nerd Font icons), `-y`, and `--no-{tools,tmux,bash,zsh,fish,claude,git,apps,wt,plugins}`.

Safe to re-run: every file it touches is backed up to `~/.config/glowup/backups/`, and it only edits its own `# >>> glowup >>>` blocks. Icons need a Nerd Font (`glowup font`).

Screenshots are rendered from the real `glowup preview` output: `python3 tools/ansi2svg.py [theme]`.
