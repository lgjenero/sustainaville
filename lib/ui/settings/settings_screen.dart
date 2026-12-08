import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../game/providers.dart';
import '../career/greybox.dart';
import 'licenses.dart';

/// Asks before the profile's progress is reset, saying what is lost; true
/// once the player confirms.
Future<bool> _confirmReset(BuildContext context) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset profile?'),
        content: const Text(
          'This forgets your titles, Codex entries, unlocked backgrounds and '
          'the introductions you have seen. Your voice and microphone '
          'settings and any career in progress are kept.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    ) ??
    false;

/// Player settings, and the credits and notices the bundled models require.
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
          SwitchListTile(
            key: const ValueKey('mic-toggle'),
            title: const Text('Talk by voice'),
            subtitle: Text(
              'Hold the microphone in a meeting to speak to a character. '
              'Speech is recognised on your device and never leaves it.'
              '${profile.micDenied ? ' Microphone access was refused: turn '
                        'this on to be asked again, or allow it in the '
                        "system's privacy settings." : ''}',
            ),
            value: profile.micOn && !profile.micDenied,
            onChanged: (on) => ref.read(profileProvider.notifier).setMicOn(on),
          ),
          ListTile(
            key: const ValueKey('reset-profile'),
            title: const Text('Reset profile'),
            subtitle: const Text(
              'Start over: forget titles, the Codex, unlocked backgrounds and '
              'introductions seen.',
            ),
            onTap: () async {
              if (await _confirmReset(context)) {
                await ref.read(profileProvider.notifier).reset();
              }
            },
          ),
          Section(
            title: 'Credits',
            children: [
              for (final credit in modelCredits) ...[
                Text(credit),
                const SizedBox(height: 6),
              ],
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  key: const ValueKey('licences'),
                  onPressed: () {
                    registerGameLicenses();
                    showLicensePage(
                      context: context,
                      applicationName: 'Sustainaville',
                    );
                  },
                  child: const Text('All licences'),
                ),
              ),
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
