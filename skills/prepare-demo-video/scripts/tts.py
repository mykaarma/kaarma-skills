"""Speak one line with Kokoro (offline, free). Usage:
  tts.py "<text>" out.wav [voice] [speed] [pronounce.json]
pronounce.json maps WORD -> IPA phonemes, e.g. {"ACV": "ˌeɪsiːvˈiː", "VIN": "vˈɪn"}.
Words in it are spliced in as phonemes so acronyms/brands are said exactly right."""
import json, os, re, subprocess, sys, pathlib
import soundfile as sf
from kokoro_onnx import Kokoro, EspeakConfig

text, out = sys.argv[1], sys.argv[2]
voice = sys.argv[3] if len(sys.argv) > 3 else "af_heart"
speed = float(sys.argv[4]) if len(sys.argv) > 4 else 1.04
pron = json.load(open(sys.argv[5])) if len(sys.argv) > 5 and os.path.exists(sys.argv[5]) else {}

cache = pathlib.Path(os.environ.get("KOKORO_DIR", pathlib.Path.home() / ".cache/prepare-demo-video/kokoro"))
def espeak():
    # bundled espeakng_loader ships a broken hard-coded path on macOS; use the system espeak-ng
    for prefix in [os.environ.get("ESPEAK_PREFIX", "")] + ["/opt/homebrew/opt/espeak-ng", "/usr/local/opt/espeak-ng", "/usr"]:
        for lib in ("lib/libespeak-ng.dylib", "lib/libespeak-ng.so.1", "lib/x86_64-linux-gnu/libespeak-ng.so.1"):
            if prefix and os.path.exists(f"{prefix}/{lib}"):
                data = next((d for d in (f"{prefix}/share/espeak-ng-data", f"{prefix}/lib/x86_64-linux-gnu/espeak-ng-data") if os.path.exists(d)), None)
                return EspeakConfig(lib_path=f"{prefix}/{lib}", data_path=data)
    sys.exit("espeak-ng not found: run scripts/setup.sh")

k = Kokoro(str(cache / "kokoro-v1.0.onnx"), str(cache / "voices-v1.0.bin"), espeak_config=espeak())
if pron:
    pat = r"\b(" + "|".join(map(re.escape, sorted(pron, key=len, reverse=True))) + r")\b"
    ph = [pron[p] if p in pron else k.tokenizer.phonemize(p, "en-us") for p in re.split(pat, text) if p.strip()]
    phon = re.sub(r"\s+([,.!?])", r"\1", " ".join(x.strip() for x in ph))
    samples, sr = k.create(phon, voice=voice, speed=speed, is_phonemes=True)
else:
    samples, sr = k.create(text, voice=voice, speed=speed, lang="en-us")
sf.write(out, samples, sr)
print(out, round(len(samples) / sr, 2))
