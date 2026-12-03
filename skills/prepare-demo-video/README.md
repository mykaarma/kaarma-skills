# prepare-demo-video — Claude Code skill

Describe your feature in your own words; Claude asks a few smart questions, shows you a
second-by-second script and snapshots, then renders a 1080p explainer video in the myKaarma look
(the style of the ACV / UVeye / traXtion / Hunter integration videos).

## Install (once)
1. Copy this folder to `~/.claude/skills/prepare-demo-video` (keep the name).
2. In a terminal: `bash ~/.claude/skills/prepare-demo-video/scripts/setup.sh`
   (macOS + Homebrew; installs ffmpeg, node, espeak-ng, a Python venv with the Kokoro voice,
   downloads the ~330 MB voice model, and puppeteer-core). Takes ~5 minutes.
3. Google Chrome must be installed (for capturing your app screens).

## Use
In Claude Code type `/prepare-demo-video`, then explain the product: what it does, who uses it,
the flow, where it runs (GVM name / prod dealer), the branch or ticket that defines the behaviour.
You'll approve three things: the script (with voice samples), the snapshots, the final video.
Videos land on your Desktop: `<Name>.mp4` (master), `<Name>-share.mp4` (≤ 29 MB),
`<Name>-web.mp4` (embed this on Confluence; made when the master is over 40 MB),
`<Name>-confluence.mp4` (full quality, if the master is over Confluence's 100 MB limit).

## What's inside
- `SKILL.md` — the workflow Claude follows; `reference/` — intake questions, storyboard, capture, production.
- `scripts/` — setup, Chrome launcher, UI step runner + sanitizer, voice, build, mix, finish.
- `template/` — starter film (6 scenes, all motion helpers), fonts, logos, music, SFX.

## Licenses
Lato and JetBrains Mono: SIL Open Font License. Material Symbols: Apache 2.0.
Music and SFX: Mixkit free license. Voice: Kokoro-82M (Apache 2.0). Rendering: HyperFrames.
