# ServiceCart Ticket Investigator films (Nov 2026): the current house style

These are internal films about one of our own tools: a company film (4:48, 11 scenes) and a two-part
getting-started film (Part 1 for non-technical people, Part 2 technical). Take pieces from them before
inventing new ones. The user approved this look after rejecting a dark "light-beam" style, a flat
Figma-like canvas and an airy explainer. They went back to the first draft and changed only what they had named.

| File | What to take from it |
|---|---|
| `film-body.html.src` | The look, the pointer focus and the scene structure. See the details below. |
| `capture.py` | Playwright capture at 1600×900 @2x from a scrubbed DEMO copy of the app. Hides tooltips and toasts and moves the mouse out of the way before each shot. Saves each element's box for every shot in `assets/ui/boxes.json`. Answers the page's health API call itself, so the screens show the state you need without changing any data. |
| `common.py` | Multi-part films: one generator holds the shared CSS and JS (sliced out of the company film) and writes each part's `template.html.tpl`. Here, focus can also target any element by CSS selector (`elBox`) and only leans part of the way, so the rest of the scene stays in view. Its `SRC` path points to the original project, so adjust it before reusing. |

**What is in `film-body.html.src`:**
- **Look:** the app's own font and colours (Urbanist, orange gradient, grey cards).
- **Backgrounds:** one solid colour per scene, wiped in with a clip-path (`.sbg`, `#bg_sN`).
- **Headlines:** the kicker and title are centred and fade out before the camera zooms in.
- **Real captures:** stacked as layers in a `.win` browser frame (`mkWin`). `layer()` switches between them with a crossfade or a tab slide.
- **Pointer focus:** the scheduler at the end of the script.
  - `glowFor()` queues targets.
  - The cursor glides onto each element's box from `BOXES`, and the camera leans in 1.15–1.32×.
  - The camera lets go when the next target is more than 1 second away.
- **Agent panel:** activity rows (`.act`), never raw commands.
- **Ending:** the product lock-up, then the myKaarma logo.

Scene layout of the company film:
- s1: opener (a ticket lands → a live agent session → the verdict)
- s2: why we built it
- s3: how it works
- s4–s9: the app on real captures (tickets, opening a ticket, the standard format, the Claude session, staying in control, trends)
- s10: a bold summary (orange background, white text)
- s11: the product name, then the myKaarma logo

Audio: `alt-light-tech` music at −15 dB, `duck_ratio` 3.5, `duck_release` 650, and no silent gaps
between lines. The scene-change whoosh in that render was too loud. mix.py now uses one soft swoosh.
