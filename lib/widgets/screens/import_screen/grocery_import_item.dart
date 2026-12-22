import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipath/data/grocery_data/grocery_data.dart';
import 'package:recipath/data/unit_enum.dart';
import 'package:recipath/l10n/app_localizations.dart';
import 'package:recipath/widgets/providers/double_number_format_notifier.dart';

class GroceryImportItem extends ConsumerWidget {
  const GroceryImportItem({
    required this.original,
    required this.current,
    required this.onTap,
    required this.clear,
    super.key,
  });

  final GroceryData original;
  final GroceryData? current;

  final void Function() onTap;
  final void Function() clear;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final doubleNumberFormat = ref.watch(doubleNumberFormatProvider);

    final localization = AppLocalizations.of(context)!;
    final unitLocalized = localizeUnits(localization);

    final colorSchema = ColorScheme.of(context);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(original.name, style: TextTheme.of(context).titleMedium),
                Text(
                  "${doubleNumberFormat.format(original.normalAmount)}${unitLocalized[original.unit]}",
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.arrow_forward),
          ),
          Expanded(
            child: GestureDetector(
              onTap: onTap,
              child: Card(
                color: current == null ? colorSchema.primaryContainer : null,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              (current ?? original).name,
                              style: TextTheme.of(context).titleMedium
                                  ?.copyWith(
                                    color: colorSchema.onPrimaryContainer,
                                  ),
                            ),
                            Text(
                              "${doubleNumberFormat.format((current ?? original).normalAmount)}${unitLocalized[(current ?? original).unit]}",
                            ),
                          ],
                        ),
                      ),
                      if (current != null)
                        GestureDetector(onTap: clear, child: Icon(Icons.clear)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
