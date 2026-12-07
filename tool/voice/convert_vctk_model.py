"""Converts Piper's en_GB-vctk-medium voice for sherpa-onnx (Mac tool).

  <venv>/bin/python tool/voice/convert_vctk_model.py --out <dir>

Downloads the pinned voice (rhasspy/piper-voices, fine-tuned from hifi_tts_92;
VCTK + Hi-Fi TTS, both CC BY 4.0), adds the metadata sherpa-onnx reads, and
writes tokens.txt with the merged vowels as private-use characters — the same
table as test/voice/fixtures/tokens.txt (checked).
"""
import argparse
import json
import sys
import urllib.request
from pathlib import Path

import onnx

sys.path.insert(0, str(Path(__file__).parent))
from espeak import MERGED  # noqa: E402  (only the PUA mapping; no espeak call)

ROOT = Path(__file__).resolve().parents[2]
BASE = "https://huggingface.co/rhasspy/piper-voices/resolve/613b6e5ad36ddca4e70e171957291483dc244d9f/en/en_GB/vctk/medium/"
FILES = ["en_GB-vctk-medium.onnx", "en_GB-vctk-medium.onnx.json", "MODEL_CARD"]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", type=Path, default=ROOT / "assets/voice/model",
                    help="where the app's voice files go (default: the bundled asset folder)")
    ap.add_argument("--downloads", required=True, type=Path, help="scratch folder for the original download")
    args = ap.parse_args()
    out = args.out
    out.mkdir(parents=True, exist_ok=True)
    src = args.downloads
    src.mkdir(parents=True, exist_ok=True)
    for f in FILES:
        if not (src / f).exists():
            print(f"downloading {f}")
            urllib.request.urlretrieve(BASE + f, src / f)
    cfg = json.loads((src / "en_GB-vctk-medium.onnx.json").read_text())

    model = onnx.load(str(src / "en_GB-vctk-medium.onnx"))
    meta = {"model_type": "vits", "comment": "piper", "language": "English", "voice": cfg["espeak"]["voice"],
            "has_espeak": "1", "n_speakers": str(cfg["num_speakers"]), "sample_rate": str(cfg["audio"]["sample_rate"])}
    del model.metadata_props[:]
    for k, v in meta.items():
        p = model.metadata_props.add()
        p.key, p.value = k, v
    onnx.save(model, str(out / "en_GB-vctk-medium.onnx"))

    lines = []
    for sym, ids in sorted(cfg["phoneme_id_map"].items(), key=lambda kv: kv[1][0]):
        lines.append(f"{MERGED.get(sym, sym)} {ids[0]}\n")
    (out / "tokens.txt").write_text("".join(lines), encoding="utf-8")
    (out / "en_GB-vctk-medium.onnx.json").write_text(json.dumps(cfg), encoding="utf-8")
    (out / "MODEL_CARD").write_bytes((src / "MODEL_CARD").read_bytes())

    fixture = (ROOT / "test/voice/fixtures/tokens.txt").read_text(encoding="utf-8")
    assert "".join(lines) == fixture, "tokens.txt differs from the phonemizer's fixture"
    print(f"wrote {out}: model, tokens.txt ({len(lines)} symbols, identical to the fixture)")


if __name__ == "__main__":
    main()
