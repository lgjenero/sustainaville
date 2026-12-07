import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sustainaville/ai/gemma_llm.dart';

part 'llm_provider.g.dart';

/// The on-device model, shared by case generation and interrogations.
@Riverpod(keepAlive: true)
GemmaLlm gemmaLlm(Ref ref) {
  final llm = GemmaLlm();
  ref.onDispose(llm.close);
  return llm;
}
