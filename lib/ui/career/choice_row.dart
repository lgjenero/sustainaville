import 'package:flutter/material.dart';

/// Election points as the pickers show them: one decimal, with a real minus
/// sign or a plus; "0.0" when it rounds to 0.
String votesText(double v) {
  final text = v.abs().toStringAsFixed(1);
  if (text == '0.0') return text;
  return '${v < 0 ? '−' : '+'}$text';
}

/// One choice of a picker: an icon that marks it when [chosen], then
/// [children]. A button while the picker is [interactive], tapped or not;
/// otherwise plain. Screen readers hear [label], and "chosen" with it.
class ChoiceRow extends StatelessWidget {
  const ChoiceRow({
    required this.label,
    required this.chosen,
    required this.interactive,
    required this.onTap,
    required this.children,
    this.checkbox = false,
    super.key,
  });

  final String label;
  final bool chosen;
  final bool interactive;

  /// Null when there is nothing to do, as on the chosen row.
  final VoidCallback? onTap;
  final List<Widget> children;

  /// A box to tick rather than one choice among several.
  final bool checkbox;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    button: interactive,
    selected: checkbox ? null : chosen,
    checked: checkbox ? chosen : null,
    enabled: interactive ? onTap != null || chosen : null,
    label: chosen && !checkbox ? '$label. chosen' : label,
    excludeSemantics: true,
    onTap: onTap,
    child: _Tap(
      interactive: interactive,
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2, right: 8),
                child: Icon(
                  checkbox
                      ? (chosen
                            ? Icons.check_box
                            : Icons.check_box_outline_blank)
                      : (chosen
                            ? Icons.radio_button_checked
                            : Icons.radio_button_unchecked),
                  size: 20,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: children,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// An [InkWell] while the picker is open, else the plain [child].
class _Tap extends StatelessWidget {
  const _Tap({
    required this.interactive,
    required this.onTap,
    required this.child,
  });

  final bool interactive;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      interactive ? InkWell(onTap: onTap, child: child) : child;
}
