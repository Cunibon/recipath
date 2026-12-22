// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_item_shopping_screen_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(recipeItemShoppingScreenNotifier)
final recipeItemShoppingScreenProvider =
    RecipeItemShoppingScreenNotifierFamily._();

final class RecipeItemShoppingScreenNotifierProvider
    extends
        $FunctionalProvider<
          AsyncValue<HistoryScreenData>,
          HistoryScreenData,
          FutureOr<HistoryScreenData>
        >
    with
        $FutureModifier<HistoryScreenData>,
        $FutureProvider<HistoryScreenData> {
  RecipeItemShoppingScreenNotifierProvider._({
    required RecipeItemShoppingScreenNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'recipeItemShoppingScreenProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$recipeItemShoppingScreenNotifierHash();

  @override
  String toString() {
    return r'recipeItemShoppingScreenProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<HistoryScreenData> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<HistoryScreenData> create(Ref ref) {
    final argument = this.argument as String;
    return recipeItemShoppingScreenNotifier(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RecipeItemShoppingScreenNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$recipeItemShoppingScreenNotifierHash() =>
    r'dbc99c078d196d7a7d94d3807ba164217da8b7bb';

final class RecipeItemShoppingScreenNotifierFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<HistoryScreenData>, String> {
  RecipeItemShoppingScreenNotifierFamily._()
    : super(
        retry: null,
        name: r'recipeItemShoppingScreenProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RecipeItemShoppingScreenNotifierProvider call(String id) =>
      RecipeItemShoppingScreenNotifierProvider._(argument: id, from: this);

  @override
  String toString() => r'recipeItemShoppingScreenProvider';
}
