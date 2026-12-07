#!/bin/sh
# Fetches the on-device model binaries (all gitignored) into assets/.
#
#   sh tool/fetch_models.sh            # copy from $WD, else download
#   WD=/path/to/whodunit sh tool/fetch_models.sh
#   sh tool/fetch_models.sh --verify   # also re-hash files already present
#
# Idempotent: a file that already exists with the right size is skipped.
# Every file is fetched to <name>.part, checked against its pinned sha256
# (see tool/README.md), and only then moved into place.
#
# Downloading the voice (no $WD) converts it for sherpa-onnx, which needs a
# Python with the onnx package:
#   python3 -m venv <venv> && <venv>/bin/pip install onnx
#   PYTHON=<venv>/bin/python sh tool/fetch_models.sh
set -e
VERIFY=0
[ "$1" = "--verify" ] && VERIFY=1
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WD="${WD:-/Users/luko/work/private/whodunit/whodunit/.claude/worktrees/voice-output}"
PYTHON="${PYTHON:-python3}"
TMP="$(mktemp -d)"
# The file being fetched; its .part goes if the script fails or is stopped.
dest=""
trap 'rm -rf "$TMP"; [ -z "$dest" ] || rm -f "$dest.part"' EXIT
trap 'exit 130' INT TERM

GEMMA=gemma-4-E2B-it.litertlm
GEMMA_SIZE=2588147712
GEMMA_SHA256=181938105e0eefd105961417e8da75903eacda102c4fce9ce90f50b97139a63c
GEMMA_URL=https://huggingface.co/litert-community/gemma-4-E2B-it-litert-lm/resolve/b3ca0d2f076785a8f4b2219ddbd2bdb99954eae1/$GEMMA

# Piper en_GB-vctk-medium, as converted by tool/voice/convert_vctk_model.py
# (sherpa-onnx metadata added; the conversion is deterministic).
VOICE=en_GB-vctk-medium.onnx
VOICE_SIZE=76973117
VOICE_SHA256=f8d6383da2da2ec5a895b694ab20c39d9b2624e04d74ee4db6658243917cdc59
VOICE_UPSTREAM_SHA256=fc3d92d266b1a6c03af2a38215e0eee430ca7fb360f641d7c3dcb17c7670c0f3
VOICE_URL=https://huggingface.co/rhasspy/piper-voices/resolve/613b6e5ad36ddca4e70e171957291483dc244d9f/en/en_GB/vctk/medium/$VOICE

# sherpa-onnx streaming zipformer en 2023-06-26, int8 (encoder, decoder, joiner).
LISTEN_NAME=sherpa-onnx-streaming-zipformer-en-2023-06-26
LISTEN_URL=https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/$LISTEN_NAME.tar.bz2
LISTEN_SHA256=639e25b578e9e997131402199419c13a941f8e4e198e2da1ce57dbf5cf401282

size_of() { wc -c <"$1" | tr -d ' '; }

# verify FILE SHA256
verify() {
  actual="$(shasum -a 256 "$1" | cut -d' ' -f1)"
  if [ "$actual" != "$2" ]; then
    echo "sha256 mismatch for $1: $actual (want $2)" >&2
    return 1
  fi
  echo "sha256 ok  $1"
}

# present DEST SIZE SHA256: DEST is there with SIZE bytes (and, with
# --verify, the right hash).
present() {
  [ -f "$1" ] && [ "$(size_of "$1")" = "$2" ] || return 1
  echo "skip   $1"
  if [ "$VERIFY" = 1 ]; then verify "$1" "$3" || exit 1; fi
  return 0
}

# install_part PART DEST SHA256: moves a verified PART over DEST.
install_part() {
  verify "$1" "$3" || { rm -f "$1"; exit 1; }
  mv "$1" "$2"
  echo "installed $2"
}

# Gemma
dest="$ROOT/assets/models/$GEMMA"
if ! present "$dest" "$GEMMA_SIZE" "$GEMMA_SHA256"; then
  mkdir -p "$(dirname "$dest")"
  if [ -f "$WD/assets/models/$GEMMA" ]; then
    cp "$WD/assets/models/$GEMMA" "$dest.part"
  else
    curl -fL -o "$dest.part" "$GEMMA_URL" || { rm -f "$dest.part"; exit 1; }
  fi
  install_part "$dest.part" "$dest" "$GEMMA_SHA256"
fi

# Voice (its tokens.txt, .onnx.json and MODEL_CARD are tracked in git)
dest="$ROOT/assets/voice/model/$VOICE"
if ! present "$dest" "$VOICE_SIZE" "$VOICE_SHA256"; then
  mkdir -p "$(dirname "$dest")"
  if [ -f "$WD/assets/voice/model/$VOICE" ]; then
    cp "$WD/assets/voice/model/$VOICE" "$dest.part"
  else
    "$PYTHON" -c 'import onnx' 2>/dev/null || {
      echo "converting the voice needs the onnx package; see the top of $0" >&2
      exit 1
    }
    mkdir -p "$TMP/voice"
    curl -fL -o "$TMP/voice/$VOICE" "$VOICE_URL"
    verify "$TMP/voice/$VOICE" "$VOICE_UPSTREAM_SHA256" || exit 1
    "$PYTHON" -I "$ROOT/tool/voice/convert_vctk_model.py" \
      --downloads "$TMP/voice" --out "$TMP/voice/out"
    mv "$TMP/voice/out/$VOICE" "$dest.part"
  fi
  install_part "$dest.part" "$dest" "$VOICE_SHA256"
fi

# Listen (its tokens.txt and bpe.vocab are tracked in git)
listen_size() {
  case "$1" in
    encoder) echo 70108816 ;;
    decoder) echo 540688 ;;
    joiner) echo 259416 ;;
  esac
}
listen_sha256() {
  case "$1" in
    encoder) echo 5022b2eca5b19d1bc104fcf33e26bc32604b7df553cd2e1f62e31dc7b05e9c87 ;;
    decoder) echo 780c63ee94c7cfa314211172e5d09b406c0da2beab5c40ea2f54cc95670b76a5 ;;
    joiner) echo abd5e30f3f16fc510605c6029dba33f10e4386bd75c5bdc30cf94076864db10d ;;
  esac
}
out="$ROOT/assets/listen/model"
mkdir -p "$out"
for part in encoder decoder joiner; do
  dest="$out/$part.onnx"
  present "$dest" "$(listen_size $part)" "$(listen_sha256 $part)" && continue
  if [ -f "$WD/assets/listen/model/$part.onnx" ]; then
    cp "$WD/assets/listen/model/$part.onnx" "$dest.part"
  else
    if [ ! -d "$TMP/$LISTEN_NAME" ]; then
      curl -fL -o "$TMP/listen.tar.bz2" "$LISTEN_URL"
      verify "$TMP/listen.tar.bz2" "$LISTEN_SHA256" || exit 1
      tar -xjf "$TMP/listen.tar.bz2" -C "$TMP"
    fi
    cp "$TMP/$LISTEN_NAME/$part-epoch-99-avg-1-chunk-16-left-128.int8.onnx" "$dest.part"
  fi
  install_part "$dest.part" "$dest" "$(listen_sha256 $part)"
done
