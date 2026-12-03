# Intake: listen, infer, ask, confirm

## 1. Listen first
The user describes the product however they like (voice dictation, rambling is fine). Capture:
what it is, who uses it, the moment of value, the flow end to end, where it runs (GVM name / prod
dealer / admin tool), which branch or ticket defines the behaviour, names that must be said right.

Then **read the code/config** for the behaviour you'll show (branch they name, else the deployed
branch). Videos state facts; facts come from code, not memory. Note anything the brief got wrong
and say so politely in the brief (e.g. "you said texts go out without products; the code skips the
event entirely — the video will say that").

## 2. Write "What I understood / what I inferred"
Short, scannable, in chat (or a doc if long). Separate **heard** from **inferred**:

```
WHAT I HEARD
- Product: … · Users: … · Moment of value: …
- Flow: A → B → C (where it runs: GVM srishti261, dealer 1)
WHAT I INFERRED (correct me)
- Audience: dealer staff + partner (external) → no internals, no competitor names
- Tone: confident, warm, light; 3rd-person narrator
- Length ≈ 2:45 · ~22 VO lines · 11 scenes
- Must-show: technician override, customer view, settings toggle
- Must-not-show: <other partners>, damage data (unused), real customer media
- Data to seed: 2 ROs (scan-first / scan-later), 1 customer with phone
- Ending: "<3 short lines>" + <Product> × myKaarma lock-up
OPEN QUESTIONS (below)
```

## 3. Ask only what you can't infer (AskUserQuestion, ≤4 per round, recommended first)
Pick from this bank; skip anything already answered.

| Topic | Question | Typical options |
|---|---|---|
| Audience | Who will watch this? | Dealers & partners (shareable) · Internal team/docs · Leadership/sales pitch · Customers |
| Use | Where will it live? | Confluence page · Sales/partner meeting · Product launch/social · Training/onboarding |
| Voice | Which speaker? (send `voices.sh` samples first; it renders all 7 voices, offer the best 4) | af_heart (warm female, default) · af_bella · bf_emma (British) · am_michael (male) |
| Pace | How fast? | Brisk 2–2.5 min · Standard 3–3.5 min · Detailed 4–5 min with every setting |
| Tone | How should it feel? | Light & enthusiastic · Calm & premium · Crisp & technical |
| Theme | Look? | myKaarma default (Lato, blue/orange gradients) · Partner co-branded · Dark premium |
| Depth | How much under the hood? | Outcome only · Outcome + data mapping · Full config walkthrough |
| Music | Music bed? | Bright corporate (default) · Light tech · Calm · None |
| Benchmark | Any video to beat / avoid looking like? | free text (never name the competitor on screen) |
| Access | Where can I capture? | GVM <name> (I'll seed data) · Prod dealer <id> read-only · Replicas only |
| Captions | Burned-in captions? | No (default) · Yes, bottom band |

Pronunciation: for every acronym/brand ask "spelled out or said as a word?" (C-C-R-C vs "Certified
Collision"). Prefer the full name in VO when it's short enough; add IPA to `pronounce.json` only for
what Kokoro gets wrong, and let the user hear it in the Gate-1 samples (or transcribe to check).

Smart follow-ups worth asking when relevant: exact product/partner spelling + pronunciation;
what must never appear; feature flags or settings to switch on; who signs off; deadline;
whether numbers (time saved, % filled) are approved claims.

## 4. Gate 1 — second-by-second script
Generate the voice first (`voice.py`) so times are real, then show:

```
| t (s)     | Scene | Voiceover                                   | On screen                                  | Source        |
|-----------|-------|---------------------------------------------|--------------------------------------------|---------------|
| 0.0–2.0   | s1    | (no voice: SFX hits only)                   | "Scan. Fill. Send." word-by-word            | graphic       |
| 2.3–6.9   | s1    | "What if your tire readings … touched the car?" | wheel scan, MPI card fills, phone pings | graphic+stock |
| 7.4–9.9   | s1    | "Let's see how ACV integrates with myKaarma." | title lock-up                            | graphic       |
| …         |       |                                             |                                            |               |
```
Plus: chosen voice (attach 1–2 sample wavs with SendUserFile; if you can't send files, name the voice and give the wav paths), pace (wpm, total), music, scene list, open risks, unverified facts.
Wait for "go" or edits. Edits to lines are cheap (cache); re-run `voice.py` and re-show changed rows.
