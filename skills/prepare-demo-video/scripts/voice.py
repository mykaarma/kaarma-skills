"""Voiceover: vo/script.json -> vo/segNN.wav + vo/timing.json + assets/voiceover.wav
script.json: [[scene, text, pause_after_seconds], ...]   (scene = "s1", "s2", ...)
project.json: {"voice": "af_heart", "speed": 1.04, "lead_in": 2.3}
Unchanged lines are reused from cache (keyed on text+voice+speed), so editing one line is cheap.
Line numbers are 0-based (#00 is the first line); W(i,f) in the template uses the same index.
Usage: voice.py <project_dir>"""
import hashlib, json, pathlib, shutil, subprocess, sys, wave

root = pathlib.Path(sys.argv[1]).resolve(); vo = root / "vo"; here = pathlib.Path(__file__).parent
cfg = json.load(open(root / "project.json"))
voice, speed, lead = cfg.get("voice", "af_heart"), cfg.get("speed", 1.04), cfg.get("lead_in", 2.3)
py = pathlib.Path.home() / ".cache/prepare-demo-video/venv/bin/python"
S = json.load(open(vo / "script.json")); (vo / "cache").mkdir(exist_ok=True)
import re
bad = [(i, w) for i, (_, text, _) in enumerate(S) for w in cfg.get("forbidden", []) if re.search(rf"\b{re.escape(w)}\b", text, re.I)]
bad += [(i, "you/your (narrate in third person)") for i, (_, text, _) in enumerate(S) if re.search(r"\b(you|your)\b", text, re.I) and not cfg.get("allow_second_person")]
if bad: sys.exit("script problems: " + "; ".join(f"line #{i}: {w}" for i, w in bad))
pron = root / "pronounce.json"
for i, (sc, text, pause) in enumerate(S):
    key = hashlib.sha1(f"{voice}|{speed}|{text}|{pron.read_text() if pron.exists() else ''}".encode()).hexdigest()[:16]
    c = vo / "cache" / f"{key}.wav"
    if not c.exists():
        subprocess.run([str(py), "-I", str(here / "tts.py"), text, str(c), voice, str(speed), str(pron)], check=True)
    shutil.copy(c, vo / f"seg{i:02d}.wav")
segs, t = [], lead
for i, (sc, text, pause) in enumerate(S):
    with wave.open(str(vo / f"seg{i:02d}.wav")) as w: d = w.getnframes() / w.getframerate()
    segs.append(dict(i=i, scene=sc, text=text, start=round(t, 3), dur=round(d, 3))); t += d + pause
TOT = round(t + cfg.get("tail", 0.6), 3)
json.dump(dict(segs=segs, total=TOT), open(vo / "timing.json", "w"), indent=0)
args = ["ffmpeg", "-loglevel", "error", "-y"] + sum([["-i", str(vo / f"seg{i:02d}.wav")] for i in range(len(S))], [])
fc = [f"[{i}:a]aformat=sample_rates=24000:channel_layouts=mono,adelay={int(s['start']*1000)}|{int(s['start']*1000)}[a{i}]" for i, s in enumerate(segs)]
fc.append("".join(f"[a{i}]" for i in range(len(S))) + f"amix=inputs={len(S)}:normalize=0,apad=whole_dur={TOT},atrim=0:{TOT},loudnorm=I=-16[o]")
subprocess.run(args + ["-filter_complex", ";".join(fc), "-map", "[o]", "-ar", "44100", str(root / "assets/voiceover.wav")], check=True)
print(f"{len(S)} lines, total {TOT}s")
for s in segs: print(f"  #{s['i']:02d} {s['scene']:>4} {s['start']:7.2f}s +{s['dur']:.2f}  {s['text']}")
