# Model provenance

Binaries are gitignored; `sh tool/fetch_models.sh` installs them (idempotent;
`--verify` re-hashes files already present). Each file is fetched to `.part`,
checked against the sha256 below, and only then moved into place. The script
copies from whodunit (`$WD`) when present and otherwise downloads.

| File | Source | Size | sha256 |
| --- | --- | --- | --- |
| `assets/models/gemma-4-E2B-it.litertlm` | HF `litert-community/gemma-4-E2B-it-litert-lm`, rev `b3ca0d2` (flutter_edge_ai catalog `LiteRtLmModels.gemma4E2bIt.generic`) | 2,588,147,712 B | `181938105e0eefd105961417e8da75903eacda102c4fce9ce90f50b97139a63c` |
| `assets/voice/model/en_GB-vctk-medium.onnx` | HF `rhasspy/piper-voices` rev `613b6e5`, `en/en_GB/vctk/medium` (CC BY 4.0, credit required), converted by `tool/voice/convert_vctk_model.py` | 76,973,117 B | `f8d6383da2da2ec5a895b694ab20c39d9b2624e04d74ee4db6658243917cdc59` |
| ↳ upstream download, before conversion | same | 76,972,979 B | `fc3d92d266b1a6c03af2a38215e0eee430ca7fb360f641d7c3dcb17c7670c0f3` |
| `assets/listen/model/encoder.onnx` | k2-fsa `sherpa-onnx-streaming-zipformer-en-2023-06-26`, int8 (Apache-2.0) | 70,108,816 B | `5022b2eca5b19d1bc104fcf33e26bc32604b7df553cd2e1f62e31dc7b05e9c87` |
| `assets/listen/model/decoder.onnx` | same | 540,688 B | `780c63ee94c7cfa314211172e5d09b406c0da2beab5c40ea2f54cc95670b76a5` |
| `assets/listen/model/joiner.onnx` | same | 259,416 B | `abd5e30f3f16fc510605c6029dba33f10e4386bd75c5bdc30cf94076864db10d` |
| ↳ release tarball `sherpa-onnx-streaming-zipformer-en-2023-06-26.tar.bz2` | GitHub `k2-fsa/sherpa-onnx` release `asr-models` | 310,414,022 B | `639e25b578e9e997131402199419c13a941f8e4e198e2da1ce57dbf5cf401282` |

The Gemma hash is the one published in whodunit's README and was re-checked with
`shasum -a 256` after the copy. The voice and listen hashes were computed from
the files copied from whodunit and cross-checked against a fresh download: the
upstream voice matches the Hugging Face LFS sha256, and converting it again
gives the same bytes; the tarball's int8 files match the copies.

## Small model files (tracked in git)

- `assets/voice/model/`: `tokens.txt` (the voice's symbols, merged vowels as
  private-use characters), `en_GB-vctk-medium.onnx.json` (speakers, inference
  settings) and `MODEL_CARD`, all written by `convert_vctk_model.py`.
- `assets/voice/en_gb_rp.dict.gz`: the pronunciation dictionary, built by
  `tool/voice/build_dictionary.py` (see `tool/voice/README.md`).
- `assets/listen/model/`: `tokens.txt` and `bpe.vocab` (the model's
  `bpe.model` as `piece score` lines).

## Converting the voice

Downloading the voice (no `$WD`) runs the conversion, which needs Python's
`onnx` package:

```bash
python3 -m venv <venv> && <venv>/bin/pip install onnx
PYTHON=<venv>/bin/python sh tool/fetch_models.sh
```
