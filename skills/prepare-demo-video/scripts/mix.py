"""Final audio: voice + looped music (ducked under the voice) + SFX cues -> assets/final-mix.wav
cues.json: [{"at": "W(3,0.5)" | "S(s2)" | 12.4, "sfx": "pop", "db": -12, "trim": null}, ...]
  W(i,f) = time at fraction f of voiceover line i; S(sN) = scene start. Expressions may add offsets: "W(3,0)-0.2".
project.json: {"music": "bright-corporate", "music_db": -15, "scene_whoosh": true}
  optional: "duck_ratio" (default 3.5: music stays audible under the voice, no dead air; 9 = hard duck),
  "duck_threshold" (0.02), "duck_release" ms (650), "scene_whoosh_db" (-22)
Every scene change gets ONE soft swoosh (band-limited, faded in, -22 dB) unless scene_whoosh is false.
The old hard "whoosh" (+ swoosh) at -9 dB hurt on headphones: don't bring it back as the scene default;
use "whoosh" only as a rare, deliberate cue at <= -20 dB.
Usage: mix.py <project_dir>"""
import json, pathlib, subprocess, sys

root = pathlib.Path(sys.argv[1]).resolve(); cfg = json.load(open(root / "project.json"))
t = json.load(open(root / "vo/timing.json")); segs, TOT = t["segs"], t["total"]
first = {}
for s in segs: first.setdefault(s["scene"], s["i"])
SCS = {k: (0.0 if n == 0 else segs[i]["start"] - 0.52) for n, (k, i) in enumerate(first.items())}
env = {"W": lambda i, f=0: segs[i]["start"] + segs[i]["dur"] * f, "S": lambda k: SCS[k]}
class Sc(dict):  # lets cues say S(s2) without quotes
    def __missing__(s, k): return k
cues = []
SOFT = "highpass=f=180,lowpass=f=4500,afade=t=in:d=0.15,"  # no sharp attack, no hiss
if cfg.get("scene_whoosh", True):
    for k, v in list(SCS.items())[1:]: cues.append((v - 0.3, "swoosh-soft", cfg.get("scene_whoosh_db", -22), None, SOFT))
cf = root / "cues.json"
for c in (json.load(open(cf)) if cf.exists() else []):
    at = c["at"] if isinstance(c["at"], (int, float)) else eval(str(c["at"]), {"__builtins__": {}}, Sc(env))
    cues.append((float(at), c["sfx"], c.get("db", -12), c.get("trim"), ""))
sfx = root / "assets/audio/sfx"; music = root / f"assets/audio/music/{cfg.get('music', 'bright-corporate')}.mp3"
args = ["ffmpeg", "-loglevel", "error", "-y", "-i", str(root / "assets/voiceover.wav"), "-stream_loop", "-1", "-i", str(music)]
fc = ["[0:a]aformat=sample_rates=44100:channel_layouts=stereo,volume=1.5dB,asplit=2[vo][sc]",
      f"[1:a]aformat=sample_rates=44100:channel_layouts=stereo,atrim=0:{TOT},asetpts=PTS-STARTPTS,volume={cfg.get('music_db', -15)}dB,afade=t=in:d=1.0,afade=t=out:st={TOT-4}:d=4[m0]",
      f"[m0][sc]sidechaincompress=threshold={cfg.get('duck_threshold', 0.02)}:ratio={cfg.get('duck_ratio', 3.5)}:attack=10:release={cfg.get('duck_release', 650)}[mus]"]
labels = ["[vo]", "[mus]"]
for k, (at, f, g, trim, pre) in enumerate(cues):
    if not (sfx / f"{f}.mp3").exists(): sys.exit(f"unknown sfx {f!r}; have: {sorted(p.stem for p in sfx.glob('*.mp3'))}")
    args += ["-i", str(sfx / f"{f}.mp3")]
    tr = f"atrim=0:{trim},afade=t=out:st={max(trim-0.3,0)}:d=0.3," if trim else ""
    ms = int(max(at, 0) * 1000)
    fc.append(f"[{k+2}:a]aformat=sample_rates=44100:channel_layouts=stereo,{pre}{tr}volume={g}dB,adelay={ms}|{ms}[x{k}]"); labels.append(f"[x{k}]")
fc.append("".join(labels) + f"amix=inputs={len(labels)}:normalize=0:duration=first,apad=whole_dur={TOT},atrim=0:{TOT},loudnorm=I=-15:TP=-1.2:LRA=9[o]")
subprocess.run(args + ["-filter_complex", ";".join(fc), "-map", "[o]", "-ar", "48000", "-ac", "2", str(root / "assets/final-mix.wav")], check=True)
print(f"mixed {len(cues)} cues over {TOT}s -> assets/final-mix.wav")
