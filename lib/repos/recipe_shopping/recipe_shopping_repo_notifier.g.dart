// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_shopping_repo_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(recipeShoppingRepoNotifier)
final recipeShoppingRepoProvider = RecipeShoppingRepoNotifierProvider._();

final class RecipeShoppingRepoNotifierProvider
    extends
        $FunctionalProvider<
          RecipeShoppingRepo,
          RecipeShoppingRepo,
          RecipeShoppingRepo
        >
    with $Provider<RecipeShoppingRepo> {
  RecipeShoppingRepoNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recipeShoppingRepoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recipeShoppingRepoNotifierHash();

  @$internal
  @override
  $ProviderElement<RecipeShoppingRepo> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RecipeShoppingRepo create(Ref ref) {
    return recipeShoppingRepoNotifier(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecipeShoppingRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecipeShoppingRepo>(value),
    );
  }
}

String _$recipeShoppingRepoNotifierHash() =>
    r'78811dcb91670cd10e41700216b431b6f7d9b1a5';
