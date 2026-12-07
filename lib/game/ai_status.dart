import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'ai_status.g.dart';

/// Where the on-device model is: only [ready] lets the player speak or type.
enum AiStatus { off, installing, loading, ready, failed }

/// The model's status. Starts [AiStatus.off] (chips and hand-written lines);
/// the app drives it through install and loading.
@Riverpod(keepAlive: true)
class AiStatusNotifier extends _$AiStatusNotifier {
  @override
  AiStatus build() => AiStatus.off;

  void set(AiStatus status) => state = status;
}
