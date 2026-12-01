# Storyboard: arc, scene recipes, copy rules

## Openers
**Partner/customer films: the cold open is NOT voiced.**
The 3 punchy words play during the silent `lead_in` (default 2.3 s) on SFX hits (cues at 0.15/0.62/1.09 s).
VO line #00 is the hook question. Pick words that compress the product: "Scan. Fill. Send." / "Estimate. Photos. Approved."
**Internal films about our own tools:** skip the 3 words; open on the product working (Investigator: a ticket
lands → the agent's activities tick by → the verdict appears), then the title.

## Endings
Partner films: 3 short lines + lock-up. Internal films: the product name as a lock-up, then it steps back and
the myKaarma logo takes the frame. No CTA and no "stay tuned" unless the user asks for one.

## Multi-part films
If the user has two audiences (e.g. everyone vs engineers), make Part 1 (what to do, non-technical) and Part 2
(how it works, what happens in which case). Each part is its own project; share CSS/JS through one generator
(`examples/investigator/common.py`). Each part ends by pointing to the same Confluence page.

## Pick the arc that fits
**Partner integration** (data comes from a third party): the table below.
**First-party feature** (a workflow inside our product): s1 cold open + hook + title (no "×" partner;
lock-up = feature name + myKaarma) → s2 who/why (the pain, in one scene) → s3 how it flows → s4–s6 the
workflow step by step on real/replica screens (one scene per user action, with the person named) →
s7 the override/control moment → s8 the outcome for the customer → s9 what the dealer can track →
s10 ending. Skip matching rules and data-mapping scenes unless the feature really has them.

## Partner-integration arc (≈3 min; drop or merge scenes for shorter cuts)
| Scene | Purpose | Recipe (template pieces) |
|---|---|---|
| s1 cold open + hook + title | Grip in 2 s, promise in 7 s | `#cold` 3 words on SFX hits → product visual answering the hook question → `#h_title` word reveal + sweep + subtitle |
| s2 how it flows | Mental model | 4 `.node`s + `.wire`s + `#pkt` travelling; each node lands on its spoken clause |
| s3 what goes in → what users see | Credibility | dark code card (field names, highlighted line per beat) left, `.slot` per field right, progress chips bottom |
| s4 rules (matching, eligibility) | Remove doubt | timeline axis + window + cards (skipped/closed/chosen), big counter |
| s5 where it shows up | Orientation | real screenshot in `.win`, `focus()` (cursor onto the exact row + camera lean), `.tag` explainer |
| s6–s7 scenarios | The "aha" | replica section fills itself (counters, health pills, sheen), "Zero clicks" chip; second path: dialog → select → APPLY |
| s8 override | Trust | technician edits one value; "their value wins" chip; keep on screen ≥2 s |
| s9–s10 controls | Admin confidence | settings dialog replica: toggles flip on spoken word; per-type options switch with preview following |
| s11 customer | Outcome | `.phone` with typing → SMS bubble → report page scroll |
| s12 summary | Recap | one event → product node → 3 outcome tags fanning out |
| s13 ending | Memorable | `#endT` 3 short lines, each on its spoken words + lock-up; flash on first line |

## Motion grammar (keep consistent)
- Background: one soft solid colour per scene (`SBG`), wiped in from alternating sides 0.2 s before the scene.
  No orbs, bokeh, blur or grid. One bold scene (summary) may use the brand colour with white text.
- Scene in: blur 18→0 + scale .93→1 (0.85 s, power3.out). Out: blur up + scale 1.07 (0.65 s).
- Headline: centred kicker + title, no capsule. In app scenes `headOff()` ~1.2 s after the first line, before zooms.
- Text: words rise from masks (`words()`), 0.08–0.1 s stagger. Chips: `show()` back-out.
- Camera: one purposeful push per scene (`cam()`), 1.1–1.6 s inOut; never zoom headlines (they live outside `.cam`).
- Pointing: `focus(sid, [x,y,w,h], t)` — cursor (Figma-style arrow, brand fill) glides onto the element's
  real box and the camera leans in 1.15–1.32×; `unfocus()` lets go. Never outline/glow rectangles.
  Click = squash + ripple + `click` SFX. Ghost trail on every move.
- Tags and key caps live outside `.cam` (zooms would push them off-frame). Prefer no key caps at all.
- Agent/AI at work: activity rows with icons that tick ("Reading the code", "Searching the logs",
  "Querying the database", "Looking up past tickets"). No commands, file paths, tool names or shortcuts.
- Show only what matters to the story; small components and secondary UI are distracting.
- Every important element appears **on its word**: `W(line, fraction)`. 0.0 = line start, 1.0 = line end.
- Depth: `dof()` blurs background cards when a dialog opens; sheen sweeps across a card when it "completes".
- SFX: one soft swoosh per scene change (automatic, −22 dB, band-limited), blip/tick per item, chime on
  success, click on clicks, sparkle on auto-fill, hit on cold open/ending. Keep SFX ≤ −9 dB under VO, and
  never use `whoosh` louder than −20 dB (it hurt). Music plays under everything; no dead silence.

## Copy rules
- Third person narrator; present tense; ≤ 18 words per line; numbers spoken as words a human would say.
- Lead with the outcome, then the mechanism. Name the user ("the technician", "the advisor", "the customer").
- One claim per line; no claims the code doesn't support; no internal system names.
- Say the override explicitly. Say what the dealer controls.
- Ending: 3 short lines, rhythm 2-3-3 words ("Scan once. See it everywhere. Save dealer hours.").
- Product names exactly as branded on screen (e.g. "traXtion"); pronunciation via `pronounce.json`.

## Replica vs real capture
- **Real capture** for context screens (route sheet, lists) — sanitized, shown in `.win`, 2x density.
- **Replica** (HTML/CSS in the template) for anything that animates, gets highlighted field-by-field, or
  must hide other partners — same colors/spacing/labels as the product, simplified, never pixel-copied.
- Build replica option lists (buttons, dropdown values) from the real form definition.
