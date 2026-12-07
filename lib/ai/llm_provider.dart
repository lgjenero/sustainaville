import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sustainaville/ai/gemma_llm.dart';

part 'llm_provider.g.dart';

/// The on-device model, shared by the move classifier and character replies.
@Riverpod(keepAlive: true)
GemmaLlm gemmaLlm(Ref ref) {
  final llm = GemmaLlm();
  ref.onDispose(llm.close);
  return llm;
}
