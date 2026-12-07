#!/bin/sh
# Fetches the on-device model binaries (all gitignored) into assets/.
#
#   sh tool/fetch_models.sh            # copy from $WD, else download
#   WD=/path/to/whodunit sh tool/fetch_models.sh
#   sh tool/fetch_models.sh --verify   # also re-hash Gemma when it exists
#
# Idempotent: a file that already exists with the right size is skipped.
# Gemma is verified against its pinned sha256 (see tool/README.md).
# Voice and listen models are copied from $WD only (their upstream conversion
# steps live in whodunit's tool/voice and tool/listen).
set -e
VERIFY=0
[ "$1" = "--verify" ] && VERIFY=1
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WD="${WD:-/Users/luko/work/private/whodunit/whodunit/.claude/worktrees/voice-output}"

GEMMA=gemma-4-E2B-it.litertlm
GEMMA_SIZE=2588147712
GEMMA_SHA256=181938105e0eefd105961417e8da75903eacda102c4fce9ce90f50b97139a63c
GEMMA_URL=https://huggingface.co/litert-community/gemma-4-E2B-it-litert-lm/resolve/b3ca0d2f076785a8f4b2219ddbd2bdb99954eae1/$GEMMA
LISTEN_URL=https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/sherpa-onnx-streaming-zipformer-en-2023-06-26.tar.bz2

size_of() { wc -c <"$1" | tr -d ' '; }

# fetch_file SRC DEST: copy SRC over unless DEST already has SRC's size.
copy_file() {
  src="$1"; dest="$2"
  if [ -f "$dest" ] && [ "$(size_of "$dest")" = "$(size_of "$src")" ]; then
    echo "skip   $dest"
    return
  fi
  mkdir -p "$(dirname "$dest")"
  cp "$src" "$dest"
  echo "copied $dest"
}

copy_dir() {
  src_dir="$1"; dest_dir="$2"
  [ -d "$src_dir" ] || return 1
  for f in "$src_dir"/*; do
    [ -f "$f" ] && copy_file "$f" "$dest_dir/$(basename "$f")"
  done
  return 0
}

# Gemma
verify_gemma() {
  actual="$(shasum -a 256 "$1" | cut -d' ' -f1)"
  if [ "$actual" != "$GEMMA_SHA256" ]; then
    echo "sha256 mismatch for $1: $actual" >&2
    return 1
  fi
  echo "sha256 ok"
}

dest="$ROOT/assets/models/$GEMMA"
if [ -f "$dest" ] && [ "$(size_of "$dest")" = "$GEMMA_SIZE" ]; then
  echo "skip   $dest"
  [ "$VERIFY" = 1 ] && verify_gemma "$dest"
else
  mkdir -p "$ROOT/assets/models"
  tmp="$dest.part"
  if [ -f "$WD/assets/models/$GEMMA" ]; then
    cp "$WD/assets/models/$GEMMA" "$tmp"
  else
    curl -fL -o "$tmp" "$GEMMA_URL" || { rm -f "$tmp"; exit 1; }
  fi
  verify_gemma "$tmp" || { rm -f "$tmp"; exit 1; }
  mv "$tmp" "$dest"
  echo "installed $dest"
fi

# Voice (Piper en_GB-vctk-medium): copy only; see whodunit tool/voice.
copy_dir "$WD/assets/voice/model" "$ROOT/assets/voice/model" ||
  echo "note: no voice model at $WD/assets/voice/model (Task 8 builds it)"

# Listen (sherpa-onnx zipformer)
if ! copy_dir "$WD/assets/listen/model" "$ROOT/assets/listen/model"; then
  if [ -f "$ROOT/assets/listen/model/encoder.onnx" ]; then
    echo "skip   assets/listen/model"
  else
    TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
    NAME=sherpa-onnx-streaming-zipformer-en-2023-06-26
    curl -sSfL -o "$TMP/m.tar.bz2" "$LISTEN_URL"
    tar -xjf "$TMP/m.tar.bz2" -C "$TMP"
    out="$ROOT/assets/listen/model"; mkdir -p "$out"
    for p in encoder decoder joiner; do
      cp "$TMP/$NAME/$p-epoch-99-avg-1-chunk-16-left-128.int8.onnx" "$out/$p.onnx"
    done
    cp "$TMP/$NAME/tokens.txt" "$out/tokens.txt"
  fi
fi
