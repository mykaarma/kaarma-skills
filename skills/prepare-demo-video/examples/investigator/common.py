"""Shared pieces for the getting-started films: the company film's look (CSS, motion helpers, pointer focus),
plus terminal windows, checklists and diagram cards. make_body(project, scenes_html, scenes_js, bg, shots) writes
build-src/film-body.html.src and template.html.tpl for the skill's build.py."""
import html, json
from pathlib import Path

SRC = Path.home() / "Desktop/Investigator-video-project/build-src/film-body.html.src"
L = SRC.read_text().split("\n")
CSS = "\n".join(L[0:127])
JS_CORE = "\n".join(L[261:291]) + "\n" + "\n".join(L[299:345])        # W/BX/CTR, mkWin, cam, motion vocab, cursor
JS_BG = "\n".join(L[346:348])                                          # solid colour wipes per scene
JS_FOCUS = "\n".join(L[535:559])                                       # pointer focus scheduler

# pointer focus also works on any element (by selector), with an optional fixed zoom (1 = no zoom)
JS_FOCUS = JS_FOCUS.replace("const [x, y, w, h] = BX(e.f.shot, e.f.name, 0), cx = x + w / 2, cy = y + h / 2;",
                            "const [x, y, w, h] = e.f.sel ? elBox(e.f.sel) : BX(e.f.shot, e.f.name, 0), cx = x + w / 2, cy = y + h / 2;")
JS_FOCUS = JS_FOCUS.replace("const Z = Math.max(1.15,", "const Z = e.f.z != null ? e.f.z : e.f.sel ? 1.12 : Math.max(1.15,")
JS_FOCUS = JS_FOCUS.replace("cam(sid, 960, 580, 1, end", "cam(sid, 960, (HOMEY[sid] || 580), 1, end")
# element targets: lean part of the way toward the target instead of centring it (keeps the rest of the scene on screen)
JS_FOCUS = JS_FOCUS.replace("if (Z > 1.06 && !camNear(e.t - 0.6, e.t + 0.4)) cam(sid, cx, cy, Z, e.t - 0.45, 0.95, IO, true);",
  "const kp = e.f.sel ? 0.35 : 1, hy = HOMEY[sid] || 580; if (Z > 1.06 && !camNear(e.t - 0.6, e.t + 0.4)) cam(sid, 960 + (cx - 960) * kp, hy + (cy - hy) * kp, Z, e.t - 0.45, 0.95, IO, true);")
assert "const kp" in JS_FOCUS
assert "elBox" in JS_FOCUS and "e.f.z" in JS_FOCUS and "HOMEY" in JS_FOCUS

CSS_EXTRA = r"""
/* ---- getting-started pieces ---- */
.term{position:absolute;border-radius:22px;overflow:hidden;background:#17181b;box-shadow:0 0 0 1px rgba(20,22,26,.2),0 40px 90px -20px rgba(20,22,26,.55);opacity:0}
.term .tb{height:44px;background:#26282c;display:flex;align-items:center;gap:9px;padding:0 18px}
.term .tb i{width:13px;height:13px;border-radius:50%;display:block}.term .tb i:nth-child(1){background:#ff6159}.term .tb i:nth-child(2){background:#ffbd2e}.term .tb i:nth-child(3){background:#28c941}
.term .tb span{margin-left:auto;margin-right:auto;font-size:16px;color:#9a9da3;font-weight:700;letter-spacing:.02em}
.term .tbd{padding:24px 30px;display:flex;flex-direction:column;gap:9px}
.tl{font-family:'JetBrains Mono',monospace;font-size:23px;line-height:1.35;color:#d7d9de;white-space:pre;opacity:0}
.tl.cmd{color:#fff}.tl.cmd::before{content:"$ ";color:#f8bd57}
.tl.dim{color:#8b8e94}.tl.hd{color:#fff;font-weight:700}
.tl .g{color:#46c27a}.tl .y{color:#f0c040}.tl .r{color:#ff6b5b}.tl .o2{color:#f8bd57}.tl b{color:#fff}
.steps{position:absolute;left:110px;top:250px;width:560px;padding:22px;display:flex;flex-direction:column;gap:8px;opacity:0}
.st{display:flex;align-items:center;gap:16px;padding:14px 16px;border-radius:16px;font-size:25px;font-weight:700;color:var(--muted)}
.st .n{width:44px;height:44px;border-radius:13px;background:#e1e2e5;color:var(--ink2);display:flex;align-items:center;justify-content:center;font-size:21px;font-weight:800;flex:none}
.st small{display:block;font-size:17px;font-weight:600;color:var(--muted);margin-top:2px}
.st .ok{margin-left:auto;font-size:30px;color:var(--good);opacity:0}
.panel{position:absolute;left:720px;top:250px;width:1090px;opacity:0}
.term.panel{height:600px}
.note{position:absolute;padding:26px 30px;opacity:0;display:flex;gap:20px;align-items:flex-start}
.note .ic{width:64px;height:64px;border-radius:18px;display:flex;align-items:center;justify-content:center;flex:none;background:#f29b232b;color:var(--acc2)}
.note .ic .ms{font-size:38px}
.note b{display:block;font-size:30px;font-weight:800;letter-spacing:-.01em;line-height:1.2}
.note small{display:block;font-size:21px;font-weight:600;color:var(--muted);margin-top:8px;line-height:1.35}
.note.warn .ic{background:#c83c281f;color:var(--bad)}.note.warn b{color:var(--bad)}
.note.good .ic{background:var(--goods);color:var(--good)}
.chip{position:absolute;display:inline-flex;align-items:center;gap:10px;height:52px;padding:0 20px;border-radius:99px;background:#fff;box-shadow:inset 0 0 0 1px var(--line),0 12px 26px -16px rgba(20,22,26,.45);font-size:21px;font-weight:700;white-space:nowrap;opacity:0}
.chip .ms{font-size:26px;color:var(--acc2)}.chip.no{color:var(--bad)}.chip.no .ms{color:var(--bad)}.chip.ok .ms{color:var(--good)}
.mac{position:absolute;width:360px;padding:26px 28px;opacity:0}
.mac .ic{width:64px;height:64px;border-radius:18px;background:#e1e2e5;display:flex;align-items:center;justify-content:center}.mac .ic .ms{font-size:38px}
.mac.me .ic{background:linear-gradient(135deg,var(--acc1),var(--acc) 52%,var(--acc2));color:#1c1304}
.mac b{display:block;font-size:28px;font-weight:800;margin-top:16px}.mac small{display:block;font-size:19px;font-weight:600;color:var(--muted);margin-top:4px}
.mac .tg{display:inline-flex;margin-top:14px;height:32px;align-items:center;padding:0 12px;border-radius:99px;font-size:16px;font-weight:800;background:#e1e2e5;color:var(--ink2)}
.mac .tg.on{background:var(--goods);color:var(--good)}.mac .tg.off{background:#c83c281f;color:var(--bad)}
.hub{position:absolute;width:420px;padding:30px 32px;opacity:0}
.hub .ic{width:76px;height:76px;border-radius:22px;background:linear-gradient(135deg,var(--acc1),var(--acc) 52%,var(--acc2));color:#1c1304;display:flex;align-items:center;justify-content:center}.hub .ic .ms{font-size:44px}
.hub b{display:block;font-size:32px;font-weight:800;margin-top:18px}.hub small{display:block;font-size:20px;font-weight:600;color:var(--muted);margin-top:6px;line-height:1.35}
.wl{position:absolute;height:6px;border-radius:6px;background:#d3d5da;overflow:hidden;opacity:0;transform-origin:left center}
.wl i{position:absolute;inset:0;display:block;background:linear-gradient(90deg,var(--acc1),var(--acc2));transform-origin:left;transform:scaleX(0)}
.pkt{position:absolute;width:18px;height:18px;margin:-6px 0 0 -9px;border-radius:50%;background:var(--acc2);box-shadow:0 0 0 6px rgba(238,132,32,.2);opacity:0}
.lbl{position:absolute;font-size:19px;font-weight:800;color:var(--acct);letter-spacing:.04em;opacity:0;white-space:nowrap}
.cf{position:absolute;left:310px;top:330px;width:1300px;padding:40px 46px;opacity:0}
.cf .crumb{font-size:21px;font-weight:700;color:var(--muted);display:flex;gap:10px;align-items:center}
.cf .crumb .ms{font-size:26px;color:#1868db}
.cf h2{font-size:52px;font-weight:800;letter-spacing:-.025em;margin-top:14px}
.cf .cmd{margin-top:26px;font-family:'JetBrains Mono',monospace;font-size:25px;background:#17181b;color:#fff;border-radius:16px;padding:20px 24px}
.cf .cmd::before{content:"$ ";color:#f8bd57}
.big2{position:absolute;left:0;right:0;text-align:center;font-size:76px;font-weight:800;letter-spacing:-.035em;line-height:1.1}
.rule{position:absolute;left:330px;width:1260px;padding:26px 32px;display:flex;align-items:center;gap:22px;opacity:0}
.rule .ic{width:64px;height:64px;border-radius:18px;background:#f29b232b;color:var(--acc2);display:flex;align-items:center;justify-content:center;flex:none}.rule .ic .ms{font-size:38px}
.rule b{font-size:34px;font-weight:700;letter-spacing:-.015em}
.cdown{position:absolute;font-size:120px;font-weight:800;letter-spacing:-.04em;opacity:0}
"""

JS_EXTRA = r"""
  // any element inside a .cam: its box in camera space (for the pointer)
  function elBox(sel) { const el = document.querySelector(sel); if (!el) { console.warn('no el', sel); return [900, 500, 100, 60]; }
    let x = 0, y = 0, n = el; while (n && !n.classList.contains('cam')) { x += n.offsetLeft; y += n.offsetTop; n = n.offsetParent; }
    return [x, y, el.offsetWidth, el.offsetHeight]; }
  const HOMEY = {}; // camera rest height per scene: app windows sit at 580, plain scenes at 540
  function mkFocus(sid, sel, z) { return { sid, sel, z }; }
  const focus = (sid, sel, t, hold = 2.2, z) => glowFor(mkFocus(sid, sel, z), t, hold);
  // a pointer for scenes without an app window
  function mkCursor(sid) {
    const cam = document.getElementById('cam' + sid.slice(1));
    const c = document.createElementNS('http://www.w3.org/2000/svg', 'svg'); c.setAttribute('class', 'cursor'); c.id = 'cur' + sid; c.setAttribute('viewBox', '0 0 24 24');
    c.innerHTML = '<path d="M4 2l16 9.5-7 1.6-3.6 6.9z" fill="#ee8420" stroke="#fff" stroke-width="1.8" stroke-linejoin="round"/>';
    cam.appendChild(c);
    for (let k = 1; k <= 3; k++) { const g = c.cloneNode(true); g.id = c.id + 'g' + k; g.setAttribute('class', 'ghost'); cam.insertBefore(g, c); }
    const r = document.createElement('div'); r.className = 'ripple'; r.id = 'rp' + sid; cam.appendChild(r);
  }
  const clickEl = (sid, sel, t) => { const [x, y, w, h] = elBox(sel); const cx = x + w / 2, cy = y + h / 2;
    tl.to(`#cur${sid}`, { keyframes: [{ scale: 0.8, duration: 0.08 }, { scale: 1, duration: 0.14 }] }, t);
    tl.fromTo(`#rp${sid}`, { x: cx, y: cy, opacity: 0.95, scale: 0.3 }, { x: cx, y: cy, opacity: 0, scale: 1.6, duration: 0.65, ease: 'power2.out', immediateRender: false }, t); };
  // terminal: a command types itself, output lines rise in
  const typeLine = (sel, t, d = 0.9) => { const el = document.querySelector(sel); const n = Math.max(6, (el.textContent || '').length);
    tl.set(sel, { opacity: 1, clipPath: 'inset(0 100% 0 0)' }, t); tl.to(sel, { clipPath: 'inset(0 0% 0 0)', duration: d, ease: `steps(${n})` }, t); };
  const lines = (sels, t, gap = 0.12) => sels.forEach((s, k) => rise(s, t + k * gap, 0.4));
  const wire = (sel, t, d = 0.7) => { tl.set(sel, { opacity: 1 }, t); tl.fromTo(`${sel} i`, { scaleX: 0 }, { scaleX: 1, duration: d, ease: IO, immediateRender: false }, t); };
  const packet = (sel, x1, y1, x2, y2, t, d = 0.9) => { tl.fromTo(sel, { x: x1, y: y1, opacity: 0 }, { keyframes: [{ opacity: 1, duration: 0.12 }, { x: x2, y: y2, duration: d, ease: 'power1.inOut' }, { opacity: 0, duration: 0.15 }], immediateRender: false }, t); };
  const pop = (sel, t, d = 0.5) => tl.fromTo(sel, { opacity: 0, scale: 0.9, y: 16 }, { opacity: 1, scale: 1, y: 0, duration: d, ease: BK, immediateRender: false }, t);
  const out = (sel, t, d = 0.35) => tl.to(sel, { opacity: 0, duration: d, ease: 'power2.in' }, t);
"""


def esc(s: str) -> str:
    return html.escape(s, quote=False)


def term(tid: str, title: str, rows: list[tuple[str, str]], style: str, cls: str = "term") -> str:
    """rows: (kind, text). kind: cmd | out | dim | hd. Text may contain <span class=g>…</span> markup (already safe)."""
    body = "".join(f'<div class="tl {k}" id="{tid}_{i}">{t}</div>' for i, (k, t) in enumerate(rows))
    return f'<div class="{cls}" id="{tid}" style="{style}"><div class="tb"><i></i><i></i><i></i><span>{esc(title)}</span></div><div class="tbd">{body}</div></div>'


def scene(sid: str, kicker: str | None, title_html: str | None, inner: str) -> str:
    n = sid[1:]
    k = f'<div class="kicker" id="k{n}"><i></i>{esc(kicker)}</div>' if kicker else ""
    t = f'<div class="ttl" id="t{n}">{title_html}</div>' if title_html else ""
    return f'<div id="{sid}" class="scene clip" data-start="{{{{{sid}_S}}}}" data-duration="{{{{{sid}_D}}}}" data-track-index="1">{k}{t}<div class="cam" id="cam{n}">{inner}</div></div>'


def words(*parts: str, last_o: bool = True) -> str:
    """Headline words; the last part gets the orange gradient."""
    out = []
    for i, p in enumerate(parts):
        o = ' class="o"' if (last_o and i == len(parts) - 1) else ""
        out.append(f'<span class="m"><span{o}>{esc(p)}</span></span>')
    return " ".join(out)


def make_body(project: Path, scenes_html: str, scenes_js: str, bg: dict[str, str], wins: dict[str, list[str]]):
    sbg = "".join(f'<div class="sbg" id="bg_{s}" style="background:{c}"></div>' for s, c in bg.items())
    first = next(iter(bg.values()))
    win_js = "\n".join(f"  mkWin('{s}', {json.dumps(v)});" for s, v in wins.items())
    body = (CSS + CSS_EXTRA + "\n</style>\n</head>\n<body>\n"
            '<div id="root" data-composition-id="main" data-start="0" data-duration="{{TOTAL}}" data-width="1920" data-height="1080">\n'
            f'  <div id="bgWrap" class="clip" data-start="0" data-duration="{{{{TOTAL}}}}" data-track-index="0" style="position:absolute;inset:0"><div id="bg" style="background:{first}"></div>{sbg}</div>\n'
            '  <audio id="mix" src="assets/final-mix.wav" data-start="0" data-duration="{{TOTAL}}" data-track-index="9"></audio>\n'
            + scenes_html +
            '\n  <div id="flashWrap" class="clip" data-start="0" data-duration="{{TOTAL}}" data-track-index="3" style="position:absolute;inset:0;pointer-events:none"><div id="flash"></div></div>\n'
            '</div>\n<script>\n' + JS_CORE.replace("<script>\n", "") + "\n" + win_js + "\n"
            "  document.querySelectorAll('.card').forEach(el => { if (!el.querySelector('.sheen')) { const sh = document.createElement('div'); sh.className = 'sheen'; el.appendChild(sh); } });\n"
            + JS_EXTRA + "\n" + JS_BG + "\n" + scenes_js + "\n" + JS_FOCUS +
            "\n  window.__timelines = window.__timelines || {}; window.__timelines['main'] = tl; tl.seek(0);\n</script>\n</body>\n</html>\n")
    (project / "build-src").mkdir(exist_ok=True)
    (project / "build-src/film-body.html.src").write_text(body)
    co = Path.home() / "Desktop/Investigator-video-project"
    orig = (co / "build-src/template.original.tpl.src").read_text()
    head = orig[:orig.index("/* ===== myKaarma video theme")]
    faces = (co / "assets/fonts/urbanist-faces.css").read_text()
    boxes = json.load(open(project / "assets/ui/boxes.json"))
    (project / "template.html.tpl").write_text(head + faces + "\n" + body.replace("/*BOXES*/{}/*END*/", json.dumps(boxes, separators=(",", ":"))).replace("/*TOOLS*/[]/*END*/", "[]"))
