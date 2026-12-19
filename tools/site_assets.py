#!/usr/bin/env python3
"""docs/fetch.svg and docs/prompts.svg for the site: real glowup output, drawn like hero.svg."""
import os, re, subprocess, sys
sys.path.insert(0, os.path.dirname(__file__))
from ansi2svg import render_lines, window, svg, palette, SGR, OSC, CW, LH, OUT, SCRIPT

def run(*args, **env):
    return subprocess.run(["bash", SCRIPT, *args], capture_output=True, text=True, env=dict(os.environ, **env)).stdout

def shot(name, lines, title, theme="kanagawa"):
    p = palette(theme)
    while lines and not lines[-1].strip(): lines.pop()
    cols = max(len(SGR.sub("", OSC.sub("", l))) for l in lines)
    w, h = int(cols * CW + 64), int(len(lines) * LH + 74)
    body = window(8, 8, w - 16, h - 16, p["BG"], p["SURFACE2"], title, p["MUTED"]) + render_lines(lines, 30, 46, p["FG"])
    open(os.path.join(OUT, name), "w", encoding="utf-8").write(svg(w, h, body))

# fetch: no user@host, IPs or disks on a public page
mods = "os:kernel:uptime:packages:de:wm:cpu:gpu:memory:locale"
out = subprocess.run(["fastfetch", "--pipe", "false", "-s", mods, "--color-keys", "38;2;126;156;216"],
                     capture_output=True, text=True).stdout
shot("fetch.svg", out.split("\n"), "glowup fetch")

prompts = []
for style, segs, name in (("round", "os name dir git time", "boss"), ("sharp", "name dir git duration", ""), ("plain", "dir git", "")):
    o = run("__pbpreview", style, segs, name, "1", "❯").split("\n")
    prompts += [f"\x1b[38;2;114;113;105m# {style}\x1b[0m", o[3].replace("git status", "").rstrip(), ""]
shot("prompts.svg", prompts, "glowup customize build")
print("wrote docs/fetch.svg docs/prompts.svg")
