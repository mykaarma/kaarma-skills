---
name: prepare-demo-video
description: Use when someone wants a product demo, explainer, walkthrough, launch or partner-integration video for a myKaarma feature, built from real UI on a GVM or production with a voiceover — or types /prepare-demo-video. Also use when revising such a video (voice, pacing, scenes, captures).
---

# Prepare Demo Video

Turn a spoken product brief into a production-grade 1080p explainer: custom motion graphics in the
myKaarma look, real (sanitized) UI captures, an offline female/male voiceover synced word-by-word,
ducked music and SFX, rendered with HyperFrames. Reference quality: the ACV / UVeye / traXtion /
Hunter × myKaarma integration videos (≈3–3.5 min each).

**Core principle: the user approves words before pixels, and pixels before the render.**
Three gates, never skipped: (1) brief + second-by-second script, (2) snapshots/contact sheet,
(3) final render. Everything else you decide yourself and explain.

## Workflow

| # | Step | You produce | Gate |
|---|------|-------------|------|
| 0 | `scripts/setup.sh` (once per machine), copy `template/` to `~/Desktop/<Name>-video-project` (or where the user prefers) | working toolchain | — |
| 1 | **Listen.** Let the user explain the product in their own words. Don't interrupt with forms. | notes | — |
| 2 | **Infer + ask.** Write "What I understood / what I inferred" (see `reference/intake.md`), then ask only what you can't infer, with AskUserQuestion (≤4 per round, recommended option first). **Wait for answers that change the story** (does the screen exist? audience? length?) before drafting; draft on defaults only for cosmetic unknowns. No branch/ticket named → ask which one defines the behaviour. | brief | — |
| 3 | **Script.** Second-by-second table: time · scene · voiceover line · what's on screen · source (real capture / replica / graphic). Voice samples via `scripts/voices.sh`. | `vo/script.json`, storyboard | **Gate 1** |
| 4 | **Capture.** `scripts/chrome.sh`, user logs in once; drive with `scripts/run.mjs` + project `sanitize.js`. Seed demo data through endpoints/simulators, never DB writes. | `assets/ui/*.png` + BOXES | — |
| 5 | **Build.** `voice.py` → edit `template.html.tpl` scenes → `build.py` → `mix.py` → `hyperframes lint`. | `index.html` | — |
| 6 | **Review.** `hyperframes snapshot --at …` on every beat; zoom crops on dense UI; send contact sheets. Self-check with the checklist below first. | contact sheets | **Gate 2** |
| 7 | **Render.** `scripts/finish.sh <project> <Name>` → master, ≤29 MB share copy, Confluence copy if >100 MB, contact sheet. Re-check the *rendered* file (fonts, sync, ending). | mp4s | **Gate 3** |
| 8 | **Deliver.** SendUserFile the share copy; give paths; offer Confluence embed (`reference/production.md`). | — | — |

Details: `reference/intake.md` (questions, brief, script format) · `reference/storyboard.md`
(story arc, scene recipes, copy rules) · `reference/capture.md` (browser driving, sanitizing,
replicas) · `reference/production.md` (voice, timing, mix, render, delivery, gotchas) ·
`examples/acv/` (the full ACV film source) · `examples/investigator/` (the current house style: solid
scene colours, centred headlines, cursor + camera focus, activity panel, multi-part generator). Lift scene
recipes from these instead of inventing new ones.

## Defaults when the user doesn't say (state them in the brief)

- Audience: dealership staff + partners; **shareable externally** → no internals (service names,
  queues, DBs, flags, endpoints beyond what a partner needs), no other partners/competitors.
- Voice `af_heart`, speed 1.04, natural and enthusiastic, **third person** ("ACV sends…", never "you").
- Length follows the content: integrations ≈ 3–3.5 min, a single first-party feature often 1.5–2.5 min. Never pad; propose the length in the brief. ~150 wpm; one idea per line; 0.35–1.6 s pauses.
- Theme: Lato, myKaarma blue `#0377B3` / orange `#ED6D22`; **one soft solid colour per scene, wiped in
  at each scene change** (no blurred orbs, bokeh or grid: users found them boring); headline (kicker + title)
  **centred, no capsule/background**, outside the camera, faded out before the camera leans into a UI.
  Internal film about one of our own tools: use **that tool's look** (its font, colours, cards) instead.
- Pointing at things: the **cursor glides to the element and the camera leans in** (`focus()`); never
  outline/glow rectangles (they drift off target after zooms). Cursor = Figma-style arrow, brand fill, white outline.
- Sound: music under the whole film (no dead silence, ducked lightly: `duck_ratio` 3.5); scene changes get
  one **soft** swoosh at −22 dB (mix.py default). Never loud whooshes: they hurt on headphones.
- Arc: cold open (3 punchy words; for internal films a catchy opener showing the product working, e.g.
  ticket lands → agent at work → answer) → hook question → title lock-up → how it flows → what goes in /
  what dealers see → matching rules → scenario walkthroughs → controls/settings → customer view →
  summary → 3-line ending + lock-up (internal films: product name, then the myKaarma logo, no CTA).
  Always show that **the user/technician can override**.
- Two audiences (e.g. "how to use it" vs "how it works")? Make **two parts**, not one long film: one project
  per part, shared helpers generated from one script (`reference/production.md` → Multi-part films).
- AI/agent at work on screen: show **activities** ("Reading the code", "Searching the logs", "Querying the
  database") with icons and ticks, never raw commands, tool names, keyboard shortcuts or tiny UI details.
- Look and feel of the real UI, **not pixel replicas**; custom graphics preferred over raw screenshots.
- Dummy people/dealers (Jordan Lee, Maya Chen, Demo Motors of Springfield); licensed stock photos
  only (Unsplash), never customer media.

## Self-check before every gate (fix, don't report)

- Every on-screen beat lands on its spoken words (`W(i,f)`), including the **ending lines**.
- Lato everywhere for the whole film — check late scenes in the *render*; serif = broken tag or font.
- No real names, phones, emails, VINs, dealer names; no other partners' names/logos; no `forbidden` words (`build.py` checks).
- Outlines/glows/cursors line up with the element they point at (zoom snapshot to verify).
- Headline capsules never clipped by camera moves; nothing overlaps the corner lock-up.
- Pronunciations right: acronyms in `pronounce.json`; listen-test (or transcribe) new names.
- Facts match the code/config on the branch the user named; anything unverified is marked "unverified" in the brief and asked, not invented. Screens that don't exist in the product are not shown as if they do (label graphics as illustrations).
- Demo numbers (counts, %, time saved) are round, plausible, flagged in the brief, and approved at Gate 1.
  With real captures, **freeze the demo data first**, then write the VO lines to match the numbers on screen.
- Cursor tips sit on their targets in zoomed snapshots; tags/chips are outside `.cam` and never cut off.
- Transitions sound soft: no `whoosh` cue louder than −20 dB; scene swoosh left at the mix.py default.

## Common mistakes (all happened in real sessions)

| Mistake | Fix |
|---|---|
| Fonts flip to Times New Roman mid-video | Stray closing tag or a font-family without fallback. `build.py` flags unbalanced tags; fonts ship locally in `assets/fonts`. |
| Ending text appears one sentence early | Key ending words to the line that *says* them: `W(lastLine, f)`, not the line before. |
| "ACV" read as "ackv", "VIN" as "V-I-N" | Add IPA to `pronounce.json`; regenerate only changed lines (cache). |
| Second-person voiceover | Third person, so dealers and partners can both watch it. |
| Other partners visible in captures | Sanitizer hides their rows/logos/sections before *every* shot. |
| Real customer photos in the film | Stock photos (Unsplash license), credited in `assets/real/CREDITS.txt`. |
| Wrong button options (e.g. Caution on Pass/Fail-only checks) | Read the actual form definition/code for each field before building replicas. |
| Rendering before the user saw anything | Gates 1 and 2 are mandatory; renders take 15–20 min. |
| Upload to Confluence fails (HTTP 500) | Master >100 MB; `finish.sh` makes a `-confluence.mp4` (CRF 17, same 1080p). |
| zsh loops over "id name" pairs don't split | Use Python or arrays for multi-field loops. |
| Orange outline boxes blink beside the element, not on it | Delete glows; `focus(sid, box, t)` moves the cursor onto the element's real box and leans the camera in. |
| "Bubbly blurry background is boring" | Solid colour per scene + clip-path wipe (template default). |
| Headline on a white frosted capsule top-left, over the UI | Centred headline, no background; `headOff()` before the camera zooms. |
| Scene-change whoosh "hurt" | mix.py now plays one band-limited swoosh at −22 dB; don't add `whoosh` at −9 again. |
| Dead silence between lines | Music runs the whole film (`music_db` −15, `duck_ratio` 3.5, `duck_release` 650). |
| Agent panel full of commands and shortcut keys | Activity rows with icons ("Reading the code…") + ticks; drop key caps. |
| Chips inside `.cam` slide off-screen when the camera zooms | Put tags/key caps directly in the scene, outside `.cam`. |
| Three rounds of new style frames, user picks the first draft | When the user liked a draft, change only what they named; offer at most one alternative frame. |
| Confluence shows "Preview unavailable" on an 80 MB video | Embed the `-web.mp4` (~1.2 Mbps, faststart, from finish.sh); link the full-quality file under it. |
| On-screen counts disagree with the voiceover | Freeze demo data before capture; write the VO numbers from the captures. |

## Red flags — stop and go back a step

- "I'll pick the voice/pace myself" without sending samples or stating it as a default → Gate 1.
- "The user will catch it in the render" → snapshot it now.
- "It's just a demo, a real screenshot with a customer's name is fine" → sanitize.
- "I'll write the scene timings by hand" → use `W(i,f)` from `vo/timing.json`.
