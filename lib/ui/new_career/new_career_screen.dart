import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../game/providers.dart';
import '../career/career_screen.dart';
import '../career/greybox.dart';
import '../preparing/preparing_screen.dart';

/// Pick a background and start a career. M1 offers the Activist only.
class NewCareerScreen extends ConsumerStatefulWidget {
  const NewCareerScreen({super.key});

  @override
  ConsumerState<NewCareerScreen> createState() => _NewCareerScreenState();
}

class _NewCareerScreenState extends ConsumerState<NewCareerScreen> {
  bool _starting = false;

  Future<void> _start() async {
    setState(() => _starting = true);
    try {
      await ref
          .read(careerProvider.notifier)
          .newCareer(backgroundId: 'activist');
      if (!mounted) return;
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => const PreparingScreen(child: CareerScreen()),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _starting = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not start: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = ref.watch(careerProvider).value;
    final replaces = current != null && current.ending == null;
    return Greybox(
      child: Scaffold(
        appBar: AppBar(title: const Text('New career')),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Choose where you come from.'),
                Section(
                  title: 'Activist',
                  children: [
                    const Text(
                      'You come from street campaigns: a clean record, little '
                      'money, and a town council seat to start from.',
                    ),
                    const SizedBox(height: 8),
                    FilledButton(
                      onPressed: _starting ? null : _start,
                      child: const Text('Start as Activist'),
                    ),
                  ],
                ),
                const Section(
                  title: 'More backgrounds',
                  children: [Text('Coming in a later version.')],
                ),
                if (replaces)
                  const Text(
                    'Starting a new career replaces the one in progress.',
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
