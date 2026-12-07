# Model provenance

Binaries are gitignored; `sh tool/fetch_models.sh` installs them (idempotent).

| File | Source | Size | sha256 |
| --- | --- | --- | --- |
| `assets/models/gemma-4-E2B-it.litertlm` | HF `litert-community/gemma-4-E2B-it-litert-lm`, rev `b3ca0d2` (flutter_edge_ai catalog `LiteRtLmModels.gemma4E2bIt.generic`) | 2,588,147,712 B | `181938105e0eefd105961417e8da75903eacda102c4fce9ce90f50b97139a63c` |
| `assets/voice/model/*` | Piper `en_GB-vctk-medium` (CC BY 4.0, credit required), copied from whodunit | 77 MB | n/a |
| `assets/listen/model/*` | sherpa-onnx streaming zipformer en 2023-06-26, int8 (Apache-2.0) | 70 MB | n/a |

The Gemma hash is the one published in whodunit's README and was re-checked with
`shasum -a 256` after the copy. The script copies from whodunit (`$WD`) when
present and otherwise downloads Gemma and the listen model.
