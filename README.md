# ✦ glowup

One script to rebuild and theme a terminal: toolchain, shells, tmux, prompt and Claude Code — all switched together with one command.

![glowup in Rosé Pine: tmux bar with Claude activity badges, starship prompt and the Claude Code status line](docs/hero.svg)

**[chxmxii.github.io/glowup](https://chxmxii.github.io/glowup)** · install:

```bash
curl -fsSL https://chxmxii.github.io/glowup/install.sh | bash
curl -fsSL https://chxmxii.github.io/glowup/install.sh | bash -s -- --theme nord -y   # options go to glowup install
```

```bash
./glowup.sh                     # pick a theme and install (first run, from a clone)
glowup theme [name|random]      # switch theme everywhere
glowup claude [name]            # switch only Claude Code (hacker, sakura, glowup-nord …)
glowup mode [name…|all|off]     # Clawd modes: beer, rapper, killer, doomsday, dune, explicit
glowup prompt minimal|powerline  # one-line prompt (folder branch ❯) or the powerline blocks
glowup customize                # one menu for everything: theme, Claude theme, prompt, Clawd, modes, icons
glowup customize build          # design your prompt step by step, with a live preview beside every choice
glowup                          # = glowup fetch: system info beside your OS logo (Fedora, macOS, Ubuntu…)
glowup fetch [clawd|img] [-w N] [--ascii]  # … or beside Clawd, or any picture as terminal art
glowup fetch --animate spin|rainbow|wave  # … and make the logo move until you press a key
glowup tools [--check|--list]   # install / audit the toolchain
glowup doctor                   # check setup
glowup uninstall                # remove glowup's changes (backups kept)
```

## Claude Code

- **Custom theme** per palette (~70 colour tokens: prompt, diffs, shimmer, subagents, ultrathink rainbow) — `/theme` lists them all
- **Status line v3** — model · folder (links to the repo) · branch with staged/modified/untracked and ahead/behind · PR link and review state · worktree, agent, output style, vim mode · session name and prompt-cache countdown on the right · heat-gradient context bar with token count · cost, lines changed, session time · 5h/7d usage limits with reset countdown · effort. Adapts to narrow terminals.
- **Clawd lives on your status line** — Claude Code's own mascot, in his real colour and shape, standing on top of the status line (`glowup buddy side` puts him beside it, `glowup buddy off` hides him). He reacts to what Claude is doing:

  <p><img src="docs/clawd/reel.gif" alt="Clawd working, needing you, done, dancing, smoking, napping, recharging and out of usage"></p>

  <table>
  <tr><td align="center"><img src="docs/clawd/working.gif" alt="working: march · run · skip"><br><sub>working: march · run · skip</sub></td><td align="center"><img src="docs/clawd/waiting.gif" alt="needs you: blushes, hops, waves"><br><sub>needs you: blushes, hops, waves</sub></td></tr>
  <tr><td align="center"><img src="docs/clawd/done.gif" alt="done: jumps for joy ♥"><br><sub>done: jumps for joy ♥</sub></td><td align="center"><img src="docs/clawd/nap.gif" alt="5 quiet minutes: naps"><br><sub>5 quiet minutes: naps</sub></td></tr>
  <tr><td align="center"><img src="docs/clawd/recharge.gif" alt="context ≥ 90%: recharges"><br><sub>context ≥ 90%: recharges</sub></td><td align="center"><img src="docs/clawd/dead.gif" alt="5h limit used up: keels over"><br><sub>5h limit used up: keels over</sub></td></tr>
  </table>

  While idle he blinks and looks around and, every 30 seconds, picks a routine — every other one is a smoke break:

  <table>
  <tr><td align="center"><img src="docs/clawd/stroll.gif" alt="stroll"><br><sub>stroll</sub></td><td align="center"><img src="docs/clawd/dance.gif" alt="dance"><br><sub>dance</sub></td></tr>
  <tr><td align="center"><img src="docs/clawd/jacks.gif" alt="jumping jacks"><br><sub>jumping jacks</sub></td><td align="center"><img src="docs/clawd/wave.gif" alt="wave"><br><sub>wave</sub></td></tr>
  <tr><td align="center"><img src="docs/clawd/smoke.gif" alt="smoke break in shades 😎"><br><sub>smoke break in shades 😎</sub></td></tr>
  </table>

- **Clawd modes** — `glowup mode beer dune` (or `all`, `off`; plain `glowup mode` lists them). Enabled modes take turns every 5 minutes; each puts a costume and props on Clawd, gives him his own idle routine and adds its spinner verbs:
  - **beer** — a foamy mug, sips, rosy cheeks, bubbles
  - **rapper** — gold chain, bobs to the beat with ♪ notes, mic drop when Claude is done
  - **killer** — hockey mask, a knife that catches the light, a slow stalk
  - **doomsday** — armour, a green hood and fluttering cape, smouldering red eyes, thunder, and a golden gauntlet whose stones glow in turn — raised, sparkling… *snap*
  - **dune** — blue-in-blue eyes, a sandwalk without rhythm over drifting dunes, spice in the air, and a sandworm that ripples, breaks the surface and rises three rows tall, jaws chomping, while he throws his hands up
  - **explicit** — naked behind a `#@$%!` censor bar, swears, uncensored spinner verbs (off unless you enable it)

  <table>
  <tr><td align="center"><img src="docs/clawd/mode-beer.gif" alt="beer"><br><sub>beer</sub></td><td align="center"><img src="docs/clawd/mode-rapper.gif" alt="rapper"><br><sub>rapper</sub></td></tr>
  <tr><td align="center"><img src="docs/clawd/mode-killer.gif" alt="killer"><br><sub>killer</sub></td><td align="center"><img src="docs/clawd/mode-doomsday.gif" alt="doomsday"><br><sub>doomsday</sub></td></tr>
  <tr><td align="center"><img src="docs/clawd/mode-dune.gif" alt="dune"><br><sub>dune</sub></td><td align="center"><img src="docs/clawd/mode-explicit.gif" alt="explicit"><br><sub>explicit</sub></td></tr>
  </table>

  <sub>Every GIF is rendered from the real status line: <code>python3 tools/clawd2gif.py</code> (or name some: <code>… beer dune</code>; on macOS add <code>CLAWD_FONT=/System/Library/Fonts/Menlo.ttc</code>).</sub>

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
