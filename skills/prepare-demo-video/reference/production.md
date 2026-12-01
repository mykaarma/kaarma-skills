# Production: voice, timing, build, mix, render, deliver

## Project layout (copied from `template/`)
```
project.json      voice, speed, lead_in, music, music_db, forbidden words
pronounce.json    WORD -> IPA (verified: ACV ˌeɪsiːvˈiː, VIN vˈɪn, UVeye juːviːˈaɪ)
vo/script.json    [[scene, line, pause_after], ...]   scenes s1..sN in order
cues.json         SFX: {"at": "W(3,0.5)" | "S(s2)+0.2" | 12.4, "sfx": "pop", "db": -12, "trim": 0.9}
template.html.tpl the film (edit this, never index.html)
assets/           fonts (local), logos, audio/music, audio/sfx, ui (captures), real (stock photos)
```
Scene ids in the template must match `vo/script.json`. Scene sN starts 0.52 s before its first line.

## Voice
- `python3 scripts/voice.py <project>` → per-line wavs (cached by text+voice+speed+pronunciations),
  `vo/timing.json`, `assets/voiceover.wav`, printed line table (use it for the Gate-1 script).
- Kokoro voices: af_heart (default, warm), af_bella, af_nicole, bf_emma, am_michael, am_fenrir, bm_george.
  `scripts/voices.sh "<line>" /tmp/out` renders samples to send with SendUserFile.
- Speed 1.0–1.08; enthusiasm comes from punctuation and short lines, not speed.
- New acronym/brand: add IPA to `pronounce.json`, regenerate, and verify (listen or transcribe with
  `npx hyperframes@0.8.163 transcribe` if available). Kokoro needs Homebrew espeak-ng (setup.sh).

## Timing in the template
- `T[i]`, `D[i]` = start/duration of line i; `W(i,f)` = time at fraction f of line i; `SC.sN.s/.e` = scene bounds.
- Place every reveal with `W()`. Re-running `voice.py` + `build.py` re-times the whole film automatically.
- `build.py` fails on unbalanced tags, unreplaced `{{…}}`, or `forbidden` words on screen.

## Mix
`python3 scripts/mix.py <project>`: VO +1.5 dB, music looped under the whole film at `music_db` (−15) with
light sidechain ducking (`duck_ratio` 3.5, `duck_release` 650 ms: music stays audible, no dead air),
one soft swoosh per scene change (`scene_whoosh_db`, default −22; highpass/lowpass + fade-in so there is no
sharp attack), cues from `cues.json`, loudnorm −15 LUFS. The old default (hard `whoosh` at −9 dB + swoosh)
hurt on headphones; keep `whoosh` for rare deliberate cues at ≤ −20 dB.
SFX names: hit whoosh swoosh-soft pop riser shimmer blip tick chime key ding sparkle-fill click toggle.
Music: bright-corporate (used in the partner videos), alt-light-tech, alt-calm (Mixkit free license).

## Review (Gate 2)
- `npx hyperframes@0.8.163 snapshot <project> --at t1,t2,… -o <dir>` → PNGs + contact sheets. Pick one
  time per beat (mid-reveal and settled). `--zoom "x,y,w,h"` for dense UI and alignment checks.
- `npx hyperframes@0.8.163 lint <project>`: errors must be 0; "nested_structure_needs_subcomposition"
  warnings for the bg/bug/flash wrappers are expected.
- Send contact sheets with a one-line note per scene; wait for edits.

## Render (Gate 3)
`scripts/finish.sh <project> <Name>` (OUT_DIR overrides ~/Desktop): build → mix → lint → render
1080p30 "high" (≈5–6 min per minute of film on an M-series Mac) → share copy sized to ≈27 MB →
`-web.mp4` (~1.2 Mbps, faststart) when master > 40 MB → `-confluence.mp4` when master >100 MB → contact sheet. Open the contact sheet and spot-check late scenes
at full res (`ffmpeg -ss <t> -i master.mp4 -frames:v 1 x.jpg`) before announcing.

## Deliver
- SendUserFile the `-share.mp4` (status proactive if the user is away). Give absolute paths for all files.
- Confluence (Cloud): **embed the `-web.mp4`**. An 80 MB CRF-17 copy uploaded fine but the player showed
  "Preview unavailable"; the ~40 MB web copy plays. Put a link to the full-quality file under the player.
  Use `ac:layout="full-width"` (no fixed width) so the video is the first thing on the page.
  Upload the file as an attachment (REST multipart, `X-Atlassian-Token: no-check`,
  Content-Type video/mp4), then prepend
  `<ac:image ac:align="center" ac:layout="center" ac:width="656"><ri:attachment ri:filename="<file>.mp4" /></ac:image>`
  to the page storage and PUT version+1. It renders as an inline player (ADF mediaSingle). Re-fetch the
  page first; respect edits the user made in the editor (e.g. their chosen width).

## Multi-part films
One project folder per part (`<Name>-part1-project`, `-part2-project`), plus a shared folder with a generator
(`common.py` + `make_partN.py`) that writes each part's `template.html.tpl` from shared CSS/JS. Re-run the
generator, then `build.py`/`finish.sh` per part. Render parts one after another, not in parallel.

## Internal films about our own tools
Use the tool's own look: its font (ship it as local woff2), colours, card style and corner radii, so the film
and the product feel like one thing. Capture from a scrubbed DEMO copy of the app (see capture.md).

## Gotchas
- Fonts: never Google Fonts at render time; local woff2 + `font-display:block`. Serif in a render = stray tag.
- Determinism: no `Math.random()`/`Date.now()` in the composition; use a seeded PRNG if you need scatter.
- Elements without `.card` that you position need `position:absolute`; fade `.ttl` in app scenes before zooms.
- Long renders: run in background; don't start two renders of the same project.
- Parallel videos (one per partner): one project folder per video; never share `assets/` between them.
- Big wavs/mp4s stay out of git; the project folder is the source of truth.
