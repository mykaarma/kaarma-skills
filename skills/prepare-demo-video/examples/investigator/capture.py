"""Captures for the getting-started films, from the scrubbed DEMO instance (port 4318), at 1600x900 @2x.
The team-mode sidebar (workers online, your name, Help with team runs, pauses) is shown by answering the page's
/api/health call with team-mode values in the browser; the app itself renders it.
Writes assets/ui/<name>.png and assets/ui/boxes.json."""
import asyncio, json, datetime
from pathlib import Path
from playwright.async_api import async_playwright

BASE = "http://localhost:4318"
OUT = Path(__file__).parent / "assets" / "ui"
OUT.mkdir(parents=True, exist_ok=True)
BOXES: dict = {}
ME = "Jordan Lee"
TEAM = {"poll": {"ok": True}, "live": False, "parallel": 3, "vpn": True, "paused": None, "jobs": {}, "briefs": {},
        "last24h": {"usd": 0, "n": 0}, "team": True, "me": ME, "workers": [ME, "Maya Chen", "Priya Nair"],
        "sharing": ["Maya Chen", "Priya Nair"], "share": False, "mine": {"main": 0, "chat": 0, "brief": 0}}
health = dict(TEAM)


async def box(pg, shot, name, sel, nth=0):
    loc = pg.locator(sel)
    if await loc.count() <= nth:
        print(f"  ! {shot}: no element for {name} ({sel})")
        return
    b = await loc.nth(nth).bounding_box()
    if b:
        BOXES.setdefault(shot, {})[name] = [round(b["x"]), round(b["y"]), round(b["width"]), round(b["height"])]


async def shot(pg, name, boxes=(), wait=600):
    await pg.mouse.move(800, 2)
    await pg.evaluate("""() => { let s = document.getElementById('capclean'); if (!s) { s = document.createElement('style'); s.id = 'capclean'; document.head.appendChild(s); }
        s.textContent = '#tip{display:none!important}.toasts{display:none!important}'; document.activeElement?.blur?.(); }""")
    await pg.wait_for_timeout(wait)
    await pg.screenshot(path=str(OUT / f"{name}.png"))
    for n, sel, *k in boxes:
        await box(pg, name, n, sel, k[0] if k else 0)
    print("  shot", name)


async def refresh_health(pg, **kw):
    global health
    health = {**TEAM, **kw}
    await pg.evaluate("loadHealth()")
    await pg.wait_for_timeout(500)


async def main():
    async with async_playwright() as p:
        b = await p.chromium.launch(channel="chrome")
        ctx = await b.new_context(viewport={"width": 1600, "height": 900}, device_scale_factor=2)
        pg = await ctx.new_page()

        async def on_health(route):
            h = dict(health)
            h["poll"] = {"at": datetime.datetime.now(datetime.timezone.utc).isoformat().replace("+00:00", "Z"), "ok": True}
            await route.fulfill(status=200, content_type="application/json", body=json.dumps(h))
        await pg.route("**/api/health", on_health)

        await pg.goto(BASE + "/?still")
        await pg.evaluate("""localStorage.clear(); localStorage.setItem('tz','PT'); localStorage.setItem('focusMode','1');
                             localStorage.setItem('sideMin','0'); localStorage.setItem('detTab','brief')""")
        team = ("team", "#nowMeta span:has-text('workers online')")
        side = [team, ("share", "#shareRow"), ("par", ".par", 0), ("live", "#liveCard"), ("now", ".now")]

        # ---- home, as Jordan Lee with two teammates online
        await pg.goto(BASE + "/?still"); await pg.wait_for_timeout(2500)
        await shot(pg, "home", side + [("row1", ".row", 0), ("lhead", "#lhead")])

        # ---- a ticket nobody has investigated yet: brief, then Start
        await pg.locator('.row[data-id="513619"]').click(); await pg.wait_for_timeout(2000)
        await pg.evaluate("window.scrollTo(0,0)")
        await shot(pg, "brief", side + [("ask", ".brief-ask"), ("start", "[data-start]", 0), ("tabs", ".dtabs"), ("title", ".dhead h1")])
        await pg.keyboard.press("Escape"); await pg.wait_for_timeout(600)

        # ---- an investigated ticket: verdict + feedback
        await pg.goto(BASE + "/?still"); await pg.wait_for_timeout(2000)
        await pg.locator('.row[data-id="500001"]').click(); await pg.wait_for_timeout(2000)
        await pg.click('[data-dtab="verdict"]'); await pg.wait_for_timeout(700); await pg.evaluate("window.scrollTo(0,0)")
        await shot(pg, "verdict", side + [("summary", ".verdict-sum"), ("owner", "#dtabPanel .pill", 0), ("facts", "#dtabPanel .facts"),
                                         ("fb", "#fbYes"), ("chat", "#openChat"), ("tabs", ".dtabs")])
        # ---- the Claude panel, with the asker's name on the question (as the team version shows it)
        await pg.click("#openChat"); await pg.wait_for_timeout(1200)
        await pg.evaluate("""(() => { const log = document.getElementById('log'); const u = [...log.querySelectorAll('.msg--user')][0];
            if (u && !u.querySelector('.msg-by')) u.insertAdjacentHTML('afterbegin', '<span class="msg-by">%s</span>');
            if (u) log.scrollTop = u.offsetTop - 120; })()""" % ME)
        await pg.wait_for_timeout(400)
        await shot(pg, "drawer-chat", [("drawer", "#drawer"), ("user", ".msg--user", 0), ("answer", "#log .msg--text", 1), ("composer", "#composer")])
        await pg.keyboard.press("Escape"); await pg.wait_for_timeout(400)

        # ---- sidebar states
        await pg.goto(BASE + "/?still"); await pg.wait_for_timeout(2500)
        await refresh_health(pg, share=True, sharing=[ME, "Maya Chen", "Priya Nair"])
        await shot(pg, "share-on", side)
        await refresh_health(pg, live=True, sharing=[])
        await pg.evaluate("live = true; renderLive()")
        await shot(pg, "live-nohelp", side + [("warn", "#nowMeta span:has-text('nobody is helping')")])
        await pg.evaluate("live = false; renderLive()")
        await refresh_health(pg, paused={"until": "2026-11-13T22:40:00Z", "reason": "Claude usage limit"})
        await shot(pg, "paused", side + [("pause", "#nowMeta span:has-text('limit')")])
        await refresh_health(pg, me=None)
        await shot(pg, "readonly", side + [("ro", "#nowMeta span:has-text('Read-only')")])

        (OUT / "boxes.json").write_text(json.dumps(BOXES, indent=1))
        await b.close()


asyncio.run(main())
