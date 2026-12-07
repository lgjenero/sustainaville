"""Builds the voice's pronunciation dictionary and test fixtures (Mac only).

  <venv>/bin/python tool/voice/build_dictionary.py --downloads <dir>

Writes:
  assets/voice/en_gb_rp.dict.gz       word<TAB>phonemes (lower-case words, PUA-merged codepoints);
                                      "~word" = mid-sentence form; "w1 w2" = how a pair is said together
  test/voice/fixtures/reference.tsv   text<TAB>sentence<US>sentence... (espeak sentence-level phonemes)
  test/voice/fixtures/tokens.txt      the voice's symbol table, PUA-mapped (symbol id)

Word sources: the CMUdict word list (BSD) and every word in the game content
(assets/content), read the way the game reads it aloud (lib/voice/normalizer.dart,
so "Fernández" is looked up as "fernandez" and "$15k" as words). See
tool/voice/README.md.
"""
import argparse
import glob
import gzip
import json
import random
import re
import subprocess
import sys
import time
import urllib.request
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import espeak  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
CMUDICT_URL = "https://raw.githubusercontent.com/cmusphinx/cmudict/74790861f652b15e4ac49015a90074ad62a27690/cmudict.dict"
VOICE_JSON_URL = ("https://huggingface.co/rhasspy/piper-voices/resolve/613b6e5ad36ddca4e70e171957291483dc244d9f/"
                  "en/en_GB/vctk/medium/en_GB-vctk-medium.onnx.json")
WORD = re.compile(r"[A-Za-z]+(?:'[A-Za-z]+)*")
FIXTURE_SIZE = 400

# Closed-class words whose pronunciation shifts inside a sentence.
FUNCTION_WORDS = """a an the and or but nor so yet if as than that this these those there then
of to in on at by for from with without into onto upon about above below over under after before
between through during against among around near off out up down
i me my mine myself you your yours yourself he him his himself she her hers herself it its itself
we us our ours they them their theirs who whom whose which what where when why how
am is are was were be been being have has had do does did done shall should will would can could
may might must not no all any some such each every both either neither other another
own same very just only also too more most much many few less least
one ones here now ever never always still again once whether while until unless because since though although""".split()
def download(url: str, dest: Path) -> Path:
    if not dest.exists():
        print(f"downloading {url}")
        urllib.request.urlretrieve(url, dest)
    return dest


def cmudict_words(path: Path) -> set:
    words = set()
    for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
        w = line.split(" ", 1)[0]
        w = re.sub(r"\(\d+\)$", "", w).lower()
        if re.fullmatch(r"[a-z]+(?:'[a-z]+)*", w):
            words.add(w)
    return words


def strings_in(value):
    if isinstance(value, str):
        yield value
    elif isinstance(value, dict):
        for v in value.values():
            yield from strings_in(v)
    elif isinstance(value, list):
        for v in value:
            yield from strings_in(v)


def content_text() -> list:
    """Every string in the game content, normalised for speech."""
    texts = []
    for f in sorted(glob.glob(str(ROOT / "assets/content/*.json"))):
        texts.extend(strings_in(json.loads(Path(f).read_text(encoding="utf-8"))))
    # Template slots are filled in at runtime; their braces are not words.
    lines = [re.sub(r"\{[^}]*\}", " ", re.sub(r"\s+", " ", t)).strip() for t in texts]
    lines = [l for l in lines if l]
    normalized = subprocess.run(["fvm", "dart", "run", "tool/voice/normalize.dart"], cwd=ROOT,
                                input="\n".join(lines) + "\n", capture_output=True, text=True,
                                check=True).stdout.splitlines()
    assert len(normalized) == len(lines), (len(normalized), len(lines))
    return normalized


def sentences_of(texts) -> list:
    out = []
    for t in texts:
        out.extend(s.strip() for s in re.findall(r"[^.!?]+[.!?]+", t) if len(s.split()) >= 2)
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--downloads", required=True, type=Path)
    args = ap.parse_args()
    args.downloads.mkdir(parents=True, exist_ok=True)

    voice = json.loads(download(VOICE_JSON_URL, args.downloads / "en_GB-vctk-medium.onnx.json").read_text())
    assert voice["espeak"]["voice"] == espeak.VOICE, voice["espeak"]
    clusters = {"".join(c) for c in voice["vowel_clusters"]}
    assert clusters == set(espeak.MERGED), clusters

    # Symbol table, PUA-mapped.
    fixtures = ROOT / "test/voice/fixtures"
    fixtures.mkdir(parents=True, exist_ok=True)
    symbols = {}
    with open(fixtures / "tokens.txt", "w", encoding="utf-8") as f:
        for sym, ids in sorted(voice["phoneme_id_map"].items(), key=lambda kv: kv[1][0]):
            s = espeak.MERGED.get(sym, sym)
            assert len(s) == 1, sym
            symbols[s] = ids[0]
            f.write(f"{s} {ids[0]}\n")

    print("collecting words")
    content = content_text()
    words = cmudict_words(download(CMUDICT_URL, args.downloads / "cmudict.dict"))
    for t in content:
        words.update(w.lower() for w in WORD.findall(t))

    print(f"phonemizing {len(words)} words")
    t0 = time.time()
    entries = []
    unknown_symbols = set()
    for w in sorted(words):
        p = espeak.phonemize_word(w)
        if not p:
            continue
        unknown_symbols.update(c for c in p if c not in symbols)
        entries.append(f"{w}\t{p}")
    assert not unknown_symbols, f"symbols missing from the voice: {sorted(unknown_symbols)}"
    # Weak (mid-sentence) forms and joined pairs, straight from espeak.
    lookup = dict(e.split("\t", 1) for e in entries)
    weak = {}
    corpus_words = {w.lower() for t in content for w in WORD.findall(t)}
    def spoken(w):
        # espeak reads a lone lower-case "i" as the letter name.
        return "I" if w == "i" else w

    for w in sorted(corpus_words | set(FUNCTION_WORDS)):
        if w not in lookup:
            continue
        chunks = espeak.in_sentence(spoken(w))
        if chunks and len(chunks) == 1 and chunks[0] != lookup[w]:
            weak[w] = chunks[0]
            entries.append(f"~{w}\t{chunks[0]}")
    pairs = 0
    for a in FUNCTION_WORDS:
        for b in FUNCTION_WORDS:
            chunks = espeak.in_sentence(f"{spoken(a)} {spoken(b)}")
            # Only pairs espeak joins into one chunk ("in the" → ɪnðə).
            if chunks and len(chunks) == 1:
                entries.append(f"{a} {b}\t{' '.join(chunks)}")
                pairs += 1
    print(f"{len(weak)} weak forms, {pairs} pairs")
    entries.sort()

    out = ROOT / "assets/voice/en_gb_rp.dict.gz"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_bytes(gzip.compress(("\n".join(entries) + "\n").encode("utf-8"), mtime=0))
    print(f"{len(entries)} entries in {time.time() - t0:.0f}s, {out.stat().st_size / 1e6:.2f} MB")

    # Reference fixture: espeak's sentence-level phonemes for game text.
    pool = sorted(set(sentences_of(content)) - {"Good evening."})
    sample = ["Good evening."] + random.Random(7).sample(pool, min(FIXTURE_SIZE - 1, len(pool)))
    with open(fixtures / "reference.tsv", "w", encoding="utf-8") as f:
        for text in sample:
            sents = espeak.phonemize_sentences(text)
            f.write(text + "\t" + "\x1f".join("".join(s) for s in sents) + "\n")
    print(f"fixture: {len(sample)} sentences")


if __name__ == "__main__":
    main()
