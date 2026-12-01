"""template.html.tpl + vo/timing.json -> index.html, then sanity-check it.
Scene sN starts SCENE_LEAD seconds before its first voiceover line (s1 starts at 0).
Placeholders: {{T}} {{D}} {{TOTAL}} {{SCENES}} {{sN_S}} {{sN_D}} {{BUG_S}} {{BUG_D}}
Checks (exit 1 on failure): unbalanced tags (the classic cause of fonts falling back to
Times New Roman mid-video), unreplaced placeholders, forbidden words from project.json.
Usage: build.py <project_dir>"""
import json, pathlib, re, sys
from html.parser import HTMLParser

SCENE_LEAD = 0.52
root = pathlib.Path(sys.argv[1]).resolve()
cfg = json.load(open(root / "project.json"))
t = json.load(open(root / "vo/timing.json")); segs, TOT = t["segs"], t["total"]
order, first = [], {}
for s in segs:
    if s["scene"] not in first: order.append(s["scene"]); first[s["scene"]] = s["i"]
st = {k: (0.0 if n == 0 else round(segs[first[k]]["start"] - SCENE_LEAD, 3)) for n, k in enumerate(order)}
SC = {k: {"s": st[k], "e": st[order[n + 1]] if n + 1 < len(order) else TOT, "first": first[k]} for n, k in enumerate(order)}
html = (root / "template.html.tpl").read_text()
html = (html.replace("{{T}}", json.dumps([s["start"] for s in segs])).replace("{{D}}", json.dumps([s["dur"] for s in segs]))
        .replace("{{TOTAL}}", str(TOT)).replace("{{SCENES}}", json.dumps(SC)))
for k in order:  # 0.1 s overlap hides seams between scenes; the last scene ends exactly at TOTAL
    pad = 0.1 if k != order[-1] else 0
    html = html.replace("{{%s_S}}" % k, str(SC[k]["s"])).replace("{{%s_D}}" % k, str(round(SC[k]["e"] - SC[k]["s"] + pad, 3)))
bug_s = SC[order[1]]["s"] if len(order) > 2 else 0
html = html.replace("{{BUG_S}}", str(bug_s)).replace("{{BUG_D}}", str(round(SC[order[-1]]["s"] - bug_s, 3)))
(root / "index.html").write_text(html)

problems = []
left = sorted(set(re.findall(r"\{\{[^}]+\}\}", html)))
if left: problems.append(f"unreplaced placeholders {left} (scene ids in template must match scenes in vo/script.json)")
VOID = {"area", "base", "br", "col", "embed", "hr", "img", "input", "link", "meta", "source", "track", "wbr", "path", "circle", "rect", "line", "polyline", "polygon", "ellipse", "stop", "use"}
class P(HTMLParser):
    def __init__(s): super().__init__(); s.stack = []
    def handle_starttag(s, tag, a):
        if tag not in VOID: s.stack.append((tag, s.getpos()[0]))
    def handle_startendtag(s, tag, a): pass
    def handle_endtag(s, tag):
        if tag in VOID: return
        if not s.stack or s.stack[-1][0] != tag:
            problems.append(f"line {s.getpos()[0]}: stray </{tag}> (open: {s.stack[-1] if s.stack else None})"); return
        s.stack.pop()
p = P(); p.feed(html)
for tag, line in p.stack:
    if tag not in ("html", "body"): problems.append(f"line {line}: <{tag}> never closed")
text = re.sub(r"<script.*?</script>|<style.*?</style>", "", html, flags=re.S)
for w in cfg.get("forbidden", []):
    if re.search(rf"\b{re.escape(w)}\b", text, re.I): problems.append(f"forbidden word on screen: {w!r}")
print(f"built index.html: {len(order)} scenes, {TOT}s")
for k in order: print(f"  {k:>4} {SC[k]['s']:7.2f} -> {SC[k]['e']:7.2f}  (first line #{first[k]})")
if problems:
    print("PROBLEMS:"); [print("  -", x) for x in problems]; sys.exit(1)
