import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../game/providers.dart';
import '../../voice/voice_provider.dart';
import '../career/greybox.dart';

/// Player settings, and the credits the bundled voice requires.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).value;
    final Widget body;
    if (profile == null) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      body = ListView(
        padding: const EdgeInsets.all(12),
        children: [
          SwitchListTile(
            key: const ValueKey('voices-toggle'),
            title: const Text('Character voices'),
            subtitle: const Text(
              'Councillors speak their lines aloud. Lines are always shown '
              'as text too.',
            ),
            value: profile.voicesOn,
            onChanged: (on) =>
                ref.read(profileProvider.notifier).setVoicesOn(on),
          ),
          const Section(
            title: 'Credits',
            children: [
              Text(voiceCredits),
              SizedBox(height: 6),
              Text(speechEngineCredits),
            ],
          ),
        ],
      );
    }
    return Greybox(
      child: Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: SafeArea(child: body),
      ),
    );
  }
}
