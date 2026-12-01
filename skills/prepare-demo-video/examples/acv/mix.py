"""Voice + ducked music + SFX, all keyed to vo3/timing.json -> assets/final-mix3.wav"""
import json, subprocess, pathlib
root = pathlib.Path(__file__).parent
t = json.load(open(root / 'vo3/timing.json')); S = t['segs']; TOT = t['total']
W = lambda i, f=0: S[i]['start'] + S[i]['dur'] * f
FIRST = dict(s2=3, s3=8, s4=17, s5=21, s6=23, s7=27, s8=32, s9=34, s10=37, s11=40, s12=42, s13=45)
st = {k: S[v]['start'] - 0.52 for k, v in FIRST.items()}; order = list(FIRST)
cues = []
def c(time, f, g, trim=None): cues.append((round(time, 3), f, g, trim))
# cold open: three hits, then a whoosh into the wheel
for x in (0.15, 0.62, 1.09): c(x, 's1143', -9, 0.9)
c(1.72, 's166', -8); c(1.95, 's1492', -12)
# opening narration: keep effects very low so every word lands
c(W(0, .22), 's3005', -20); c(W(0, .8), 's166', -20); c(W(1, .2), 's1492', -20)
c(W(2, 0) - 1.0, 's2608', -14); c(W(2, .05), 's1143', -9, 2.2); c(W(2, .6), 's2350', -16)
# scene changes
for k in order: c(st[k] - 0.5, 's166', -9); c(st[k] + 0.05, 's1492', -14)
# S2
for i, f in [(4, 0), (4, .48), (5, .1), (6, .1), (7, .2)]: c(W(i, f), 's2364', -13)
c(W(4, .78), 's3005', -9)
# S3
for i in [9, 11, 12, 13, 14, 15, 16]: c(W(i, 0) + 0.1, 's2358', -12)
c(W(10, .35), 's3005', -12); c(W(10, .8), 's871', -14); c(W(13, .72), 's1125', -10)
for f in (.66, .76, .92): c(W(14, f), 's2358', -13)
c(W(16, .7), 's2344', -15)
# S4
c(W(17, .9), 's3005', -10); c(W(18, .1), 's2608', -13); c(W(20, .4), 's1492', -13); c(W(20, .85), 's871', -12)
# S5
c(W(21, .75), 's2344', -14)
# S6
c(W(24, .62), 's871', -13); c(W(24, .88), 's2908', -10, 1.4); c(W(25, 0), 's1492', -13); c(W(26, .44), 's1125', -9); c(W(26, .6), 's2358', -12)
# S7
c(W(27, .85), 's3005', -9)
for x in [W(28, .85), W(29, .6), W(31, .35)]: c(x, 's2568', -6)
c(W(31, .75), 's871', -13); c(W(31, .95), 's2350', -15)
# S8
c(W(32, .2), 's2568', -6); c(W(32, .35), 's1492', -12); c(W(33, 0), 's1492', -13)
# S9
c(W(35, .35), 's2568', -6); c(W(36, .5), 's1133', -8); c(W(36, .52), 's2344', -15)
# S10
for f in (.02, .34, .75): c(W(38, f), 's1125', -9)
c(W(39, .45), 's1133', -9); c(W(39, 1) + .4, 's1133', -10)
# S11
c(W(40, .47), 's3005', -8)
for i, f in [(40, .6), (40, .88), (41, .05)]: c(W(i, f), 's2358', -13)
# S12
for f in (.28, .5, .78): c(W(43, f), 's3005', -13)
c(W(44, 0) - .1, 's1492', -12); c(W(44, .2), 's871', -12)
# S13
c(W(45, 0) - 1.0, 's2608', -11); c(W(45, 0), 's1143', -9, 2.2); c(W(46, 0), 's2350', -14); c(W(47, .3), 's1143', -10, 2.0)
args = ["ffmpeg", "-loglevel", "error", "-y", "-i", "assets/voiceover3.wav", "-i", "assets/audio/music/m114.mp3"]
fc = ["[0:a]aformat=sample_rates=44100:channel_layouts=stereo,volume=1.5dB,asplit=2[vo][sc]",
      f"[1:a]aformat=sample_rates=44100:channel_layouts=stereo,atrim=0:{TOT},asetpts=PTS-STARTPTS,volume=-17dB,afade=t=in:d=1.0,afade=t=out:st={TOT-4}:d=4[m0]",
      "[m0][sc]sidechaincompress=threshold=0.02:ratio=9:attack=10:release=400[mus]"]
labels = ["[vo]", "[mus]"]
for k, (time, f, g, trim) in enumerate(cues):
    args += ["-i", f"assets/audio/sfx/{f}.mp3"]
    tr = f"atrim=0:{trim},afade=t=out:st={max(trim-0.3,0)}:d=0.3," if trim else ""
    ms = int(max(time, 0) * 1000)
    fc.append(f"[{k+2}:a]aformat=sample_rates=44100:channel_layouts=stereo,{tr}volume={g}dB,adelay={ms}|{ms}[x{k}]"); labels.append(f"[x{k}]")
fc.append("".join(labels) + f"amix=inputs={len(labels)}:normalize=0:duration=first,apad=whole_dur={TOT},atrim=0:{TOT},loudnorm=I=-15:TP=-1.2:LRA=9[o]")
args += ["-filter_complex", ";".join(fc), "-map", "[o]", "-ar", "48000", "-ac", "2", "assets/final-mix3.wav"]
subprocess.run(args, check=True, cwd=root); print('cues', len(cues), 'total', TOT)
