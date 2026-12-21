import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';
import 'package:recipath/data/grocery_data/grocery_data.dart';
import 'package:recipath/data/ingredient_data/ingredient_data.dart';
import 'package:recipath/data/unit_enum.dart';
import 'package:recipath/drift/database.dart';

part 'recipe_step_data.freezed.dart';
part 'recipe_step_data.g.dart';

@freezed
abstract class RecipeStepData with _$RecipeStepData {
  const factory RecipeStepData({
    required String id,
    required String description,
    required IList<IngredientData> ingredients,
    required int? minutes,
  }) = _RecipeStepData;

  factory RecipeStepData.fromJson(Map<String, Object?> json) =>
      _$RecipeStepDataFromJson(json);

  factory RecipeStepData.fromTable(RecipeStepTableData data) => RecipeStepData(
    id: data.id,
    description: data.description,
    ingredients: IList(),
    minutes: data.minutes,
  );
}

extension RecipeStepDataFunctions on RecipeStepData {
  String toReadable({
    required IMap<String, GroceryData> groceries,
    required Map<UnitEnum, String> unitLocalized,
    required NumberFormat doubleNumberFormat,
  }) => [
    description,
    for (final ingredient in ingredients)
      "● ${ingredient.toReadable(grocery: groceries[ingredient.groceryId]!, unitLocalized: unitLocalized, doubleNumberFormat: doubleNumberFormat)}",
  ].join("\n");
}
