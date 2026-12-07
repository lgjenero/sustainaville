"""Piper-style phonemes from Homebrew's libespeak-ng (Mac-only build tool).

espeak-ng is GPL-3: it runs here, offline, to produce data. It is never linked
into or shipped with the app.

Mirrors piper's EspeakPhonemizer: phonemes per clause, the clause terminator
kept (plus a space after , ; :), NFD-decomposed into codepoints, then the
voice's vowel clusters merged and mapped to private-use characters.
"""
import ctypes
import re
import unicodedata

LIBRARY = "/opt/homebrew/lib/libespeak-ng.dylib"
VOICE = "en-gb-x-rp"

# Merged vowels -> the private-use characters tokens.txt maps to ids 161..165.
MERGED = {"aɪ": "", "aʊ": "", "ɔɪ": "", "eɪ": "", "oʊ": ""}

_lib = ctypes.cdll.LoadLibrary(LIBRARY)
_lib.espeak_Initialize.argtypes = [ctypes.c_int, ctypes.c_int, ctypes.c_char_p, ctypes.c_int]
_lib.espeak_SetVoiceByName.argtypes = [ctypes.c_char_p]
_lib.espeak_TextToPhonemes.restype = ctypes.c_char_p
_lib.espeak_TextToPhonemes.argtypes = [ctypes.POINTER(ctypes.c_char_p), ctypes.c_int, ctypes.c_int]
_lib.espeak_Initialize(0x02, 0, None, 0)  # AUDIO_OUTPUT_SYNCHRONOUS, default data path
_lib.espeak_SetVoiceByName(VOICE.encode())

_UTF8, _IPA = 1, 0x02


def _raw(text: str) -> str:
    buf = ctypes.c_char_p(text.encode())
    ptr = ctypes.pointer(buf)
    parts = []
    while buf.value:
        out = _lib.espeak_TextToPhonemes(ptr, _UTF8, _IPA)
        if out:
            parts.append(out.decode())
    # Drop language-switch flags such as "(en)".
    return re.sub(r"\([^)]+\)", "", " ".join(parts)).strip()


def _merge(phones):
    out, i = [], 0
    while i < len(phones):
        pair = "".join(phones[i:i + 2])
        if pair in MERGED:
            out.append(MERGED[pair])
            i += 2
        else:
            out.append(phones[i])
            i += 1
    return out


def _codepoints(s: str):
    return list(unicodedata.normalize("NFD", s))


def phonemize_word(word: str) -> str:
    """One word on its own, as a string of token codepoints."""
    return "".join(_merge(_codepoints(_raw(word))))


def phonemize_sentences(text: str) -> list:
    """Sentences of token codepoints, the way piper phonemizes text."""
    sentences = []
    for sentence in re.findall(r"[^.!?]+[.!?]*", text):
        phones = []
        for clause, term in re.findall(r"([^,;:.!?]+)([,;:.!?]*)", sentence):
            if not clause.strip():
                continue
            s = _raw(clause.strip()) + term[:1]
            if term[:1] in (",", ":", ";"):
                s += " "
            phones.extend(_codepoints(s))
        phones = _merge(phones)
        while phones and phones[-1] == " ":
            phones.pop()
        if phones:
            sentences.append(phones)
    return sentences


_CARRIER_BEFORE = "the cat said"
_CARRIER_AFTER = "today"


def in_sentence(words: str):
    """How espeak says [words] in the middle of a sentence, between content
    words: a list of space-separated chunks, or None if the carrier didn't
    segment cleanly."""
    full = "".join(_merge(_codepoints(_raw(f"{_CARRIER_BEFORE} {words} {_CARRIER_AFTER}"))))
    before = len(_raw(_CARRIER_BEFORE).split())
    chunks = full.split(" ")
    after = len(_raw(_CARRIER_AFTER).split())
    if len(chunks) <= before + after:
        return None
    middle = chunks[before:len(chunks) - after]
    # The carrier's own words must be unchanged, or the split is unreliable.
    if " ".join(chunks[:before]) != "".join(_merge(_codepoints(_raw(_CARRIER_BEFORE)))):
        return None
    return middle
