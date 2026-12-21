// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_version_history_screen_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(recipeVersionHistoryScreenNotifier)
final recipeVersionHistoryScreenProvider =
    RecipeVersionHistoryScreenNotifierFamily._();

final class RecipeVersionHistoryScreenNotifierProvider
    extends
        $FunctionalProvider<
          AsyncValue<RecipeVersionHistoryScreenData>,
          RecipeVersionHistoryScreenData,
          FutureOr<RecipeVersionHistoryScreenData>
        >
    with
        $FutureModifier<RecipeVersionHistoryScreenData>,
        $FutureProvider<RecipeVersionHistoryScreenData> {
  RecipeVersionHistoryScreenNotifierProvider._({
    required RecipeVersionHistoryScreenNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'recipeVersionHistoryScreenProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() =>
      _$recipeVersionHistoryScreenNotifierHash();

  @override
  String toString() {
    return r'recipeVersionHistoryScreenProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<RecipeVersionHistoryScreenData> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<RecipeVersionHistoryScreenData> create(Ref ref) {
    final argument = this.argument as String;
    return recipeVersionHistoryScreenNotifier(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RecipeVersionHistoryScreenNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$recipeVersionHistoryScreenNotifierHash() =>
    r'2e8cb951434784445e113d8e8faba6b9bd08f850';

final class RecipeVersionHistoryScreenNotifierFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<RecipeVersionHistoryScreenData>,
          String
        > {
  RecipeVersionHistoryScreenNotifierFamily._()
    : super(
        retry: null,
        name: r'recipeVersionHistoryScreenProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RecipeVersionHistoryScreenNotifierProvider call(String id) =>
      RecipeVersionHistoryScreenNotifierProvider._(argument: id, from: this);

  @override
  String toString() => r'recipeVersionHistoryScreenProvider';
}
