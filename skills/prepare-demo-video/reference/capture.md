# Capture: drive the real UI safely

## Browser
`scripts/chrome.sh <url>` starts a separate Chrome (port 9333, own profile under
`~/.cache/prepare-demo-video/chrome-profile`). Ask the user to log in once in that window
(GVM SSO, prod, admin tools); the session persists across runs. Never type passwords yourself.

## Driving + screenshots
Write steps as JSON and run `node scripts/run.mjs <tab> steps.json <project>/sanitize.js`:
```json
[{"goto":"https://<gvm>.mykaarma.dev/service-cart-frontend/?current_dealer_associate_uuid=<DA>"},
 {"wait":2500},
 {"click":"Route Sheet"}, {"wait":1500},
 {"box":"css:tr.ro-48213", "as":"row"},
 {"shot":"assets/ui/routesheet.png"}]
```
- Screenshots are 1920×1080 CSS px at 2x. `BOXES` gives element rects → cursor targets and zoom centres
  for `focus()` on real coordinates (divide by nothing: rects are CSS px). Record a box for every element
  the voiceover points at, in every shot it appears in.
- Alternative for our own web apps: a Playwright script (`examples/investigator/capture.py`): 1600×900 @2x,
  hides tooltips/toasts, parks the mouse, writes `assets/ui/boxes.json`; the film shows the shots in a
  `.win` at 0.9 scale and maps boxes with `BX()`/`CTR()`.
- Use `{"eval":"..."}` to read values or tidy the DOM (close banners, expand a section).
- One tab name per surface (admin, service-cart, customer) so runs reuse the right tab.
- Apps inside iframes: open the iframe URL directly (http IP iframes often break).

## Sanitizer (mandatory)
Copy `scripts/sanitize.example.js` to the project as `sanitize.js` and fill the map before the
first shot: staff names, customer names, dealer names, phones, emails, ids, other partners
(rows, menu items, logos, sections), admin subtitles that list other partners. Re-check every
screenshot visually; add to the sanitizer rather than painting over images.

## Demo data
- **Our own internal tools:** run a separate DEMO copy (copy of the database in a scratch HOME, own port,
  a DEMO flag that turns off polling, background runs and outbound calls). Scrub every real name with a
  mapping applied to the copy (people, dealers, places, customer phrases), then check the screens visually.
  Never capture from the live instance.
- **Freeze the numbers before writing the VO:** once captured, the counts on screen are the script's facts
  ("36 of 47 had no reply"). Re-capture means re-checking every number line.
- Seed through product endpoints, simulators (e.g. partner simulator on the GVM) or the UI itself.
  **Never write databases directly.** Record what you created (ROs, customers, scans) in the project README.
- Use the same dummy cast across scenes: Jordan Lee (BMW X5), Maya Chen (Audi Q5), Ethan Brooks
  (Ford F-150); dealer "Demo Motors of Springfield"; VINs ending in recognisable digits.
- Production: read-only unless the user explicitly authorises a change; prefer GVM.

## Photos and logos
- Vehicle/product photos: Unsplash (free license); crop non-mirrored framings; credit in
  `assets/real/CREDITS.txt`. Never customer images from prod buckets.
- Logos: official asset URLs (static.mykaarma.com, partner press kits); keep aspect; on dark rows
  use a light variant.
