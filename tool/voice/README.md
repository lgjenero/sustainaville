# Voice tools (Mac only)

Copied from whodunit (`tool/voice` at e0f4df7) and adapted to Sustainaville's
content.

Councillors speak with Piper's `en_GB-vctk-medium` voice (rhasspy/piper-voices
rev 613b6e5, fine-tuned from `hifi_tts_92`; datasets VCTK and Hi-Fi TTS, both
CC BY 4.0, credited in the game's settings screen) through `sherpa_onnx`. The
app phonemizes text itself (`lib/voice/`), from a dictionary these tools build.

## Setup

```bash
brew install espeak-ng          # GPL-3: used here offline only, never shipped
python3 -m venv <venv> && <venv>/bin/pip install onnx   # only for the conversion
```

## Build the dictionary and fixtures

```bash
python3 tool/voice/build_dictionary.py --downloads <scratch dir>
```

Writes `assets/voice/en_gb_rp.dict.gz` (word → phonemes),
`test/voice/fixtures/reference.tsv` (espeak's sentence-level phonemes for 400
sentences of game content) and `test/voice/fixtures/tokens.txt` (the voice's
symbols). Content strings are read the way the game reads them aloud
(`tool/voice/normalize.dart`, so accents are folded and `$15k` becomes words).
Rerun it when game content changes; `test/voice/content_coverage_test.dart`
fails when a content word would only be guessed by letter-to-sound.

## Convert the voice for sherpa-onnx

```bash
<venv>/bin/python tool/voice/convert_vctk_model.py --downloads <scratch dir> --out <dir>
```

Downloads the pinned voice, adds sherpa-onnx's metadata and writes
`tokens.txt` (checked identical to the phonemizer's fixture). The conversion is
deterministic; `tool/fetch_models.sh` runs it when it downloads the voice and
checks the result against the pinned sha256 in `tool/README.md`.

## Sources

The CMUdict word list (BSD, cmusphinx/cmudict@74790861) and every word in
`assets/content/`. Pronunciations are espeak-ng's `en-gb-x-rp` output (the
voice's training accent). The five diphthongs the voice merges (`aɪ aʊ ɔɪ eɪ
oʊ`) are stored as U+E000–U+E004, which the converted `tokens.txt` maps to ids
161–165.
