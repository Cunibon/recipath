import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipath/l10n/app_localizations.dart';
import 'package:recipath/widgets/screens/settings_screen/providers/dark_mode_provider.dart';
import 'package:recipath/widgets/screens/settings_screen/setting_toggle.dart';

class DarkModeToggle extends ConsumerWidget {
  const DarkModeToggle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final darkMode = ref.watch(darkModeProvider);

    return SettingToggle(
      text: AppLocalizations.of(context)!.darkMode,
      value: darkMode,
      onChanged: (value) => ref.read(darkModeProvider.notifier).set(value),
    );
  }
}
