/// Notices for the models and engines bundled in the app, shown on the
/// licences page (Flutter's LicenseRegistry) beside the Dart packages' own.
library;

import 'package:flutter/foundation.dart';

import '../../voice/voice_provider.dart';

/// The Gemma notice its terms require with every copy of the model.
const String gemmaNotice =
    'Language model: Gemma 4 E2B (instruction-tuned, LiteRT-LM build), by '
    'Google. Gemma is provided under and subject to the Gemma Terms of Use '
    'found at ai.google.dev/gemma/terms';

/// The speech recogniser.
const String listenModelCredits =
    'Speech recognition: sherpa-onnx streaming Zipformer (English, '
    '2023-06-26, int8), converted by k2-fsa from the icefall LibriSpeech '
    'streaming Zipformer (huggingface.co/Zengwei/icefall-asr-librispeech-'
    'streaming-zipformer-2023-05-17), Apache License 2.0; trained on the '
    'LibriSpeech corpus (openslr.org/12, CC BY 4.0).';

/// The runtime the language model runs on.
const String liteRtLmCredits =
    'LiteRT-LM (Google AI Edge), Apache License 2.0 — '
    'github.com/google-ai-edge/LiteRT-LM';

/// The word list behind the voice's pronunciation dictionary.
const String cmudictCredits =
    'Pronunciation word list: CMUdict (cmusphinx/cmudict), Copyright (C) '
    '1993-2015 Carnegie Mellon University, BSD-style licence — '
    'github.com/cmusphinx/cmudict/blob/master/LICENSE. Its words, with the '
    "game's own, were respelt in British RP to build en_gb_rp.dict.gz.";

/// Everything above, for the settings credits.
const List<String> modelCredits = [
  gemmaNotice,
  liteRtLmCredits,
  listenModelCredits,
  voiceCredits,
  speechEngineCredits,
  cmudictCredits,
];

var _registered = false;

/// Adds the notices to [LicenseRegistry]; later calls do nothing.
void registerGameLicenses() {
  if (_registered) return;
  _registered = true;
  LicenseRegistry.addLicense(
    () => Stream.fromIterable(const [
      LicenseEntryWithLineBreaks(['Gemma'], gemmaNotice),
      LicenseEntryWithLineBreaks(['LiteRT-LM'], liteRtLmCredits),
      LicenseEntryWithLineBreaks(['Streaming Zipformer'], listenModelCredits),
      LicenseEntryWithLineBreaks(['Piper VCTK voice'], voiceCredits),
      LicenseEntryWithLineBreaks(['sherpa-onnx'], speechEngineCredits),
      LicenseEntryWithLineBreaks(['CMUdict'], cmudictCredits),
    ]),
  );
}
