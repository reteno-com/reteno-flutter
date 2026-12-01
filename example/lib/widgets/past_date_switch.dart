import 'package:flutter/material.dart';

/// When on, the example sends custom events, recommendation events and
/// orders with yesterday's date. Shared by all pages.
final ValueNotifier<bool> usePastDate = ValueNotifier<bool>(false);

/// Date for example events: now, or the same time yesterday.
DateTime eventDate() {
  final now = DateTime.now();
  return usePastDate.value ? now.subtract(const Duration(days: 1)) : now;
}

/// Bottom bar switch for [usePastDate].
class PastDateSwitch extends StatelessWidget {
  const PastDateSwitch({super.key, this.title = "Send with yesterday's date"});

  final String title;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(height: 1),
          ValueListenableBuilder<bool>(
            valueListenable: usePastDate,
            builder: (context, value, _) => SwitchListTile(
              title: Text(title),
              value: value,
              onChanged: (newValue) => usePastDate.value = newValue,
            ),
          ),
        ],
      ),
    );
  }
}
