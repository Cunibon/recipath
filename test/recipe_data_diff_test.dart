import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recipath/data/ingredient_data/ingredient_data.dart';
import 'package:recipath/data/recipe_data/recipe_change.dart';
import 'package:recipath/data/recipe_data/recipe_data.dart';
import 'package:recipath/data/recipe_data/recipe_data_diff.dart';
import 'package:recipath/data/recipe_step_data/recipe_step_data.dart';
import 'package:recipath/data/unit_enum.dart';

IngredientData ingredient(String groceryId, double amount, [UnitEnum? unit]) =>
    IngredientData(
      id: '$groceryId-$amount',
      amount: amount,
      unit: unit ?? UnitEnum.g,
      groceryId: groceryId,
    );

RecipeStepData step(
  String description, {
  List<IngredientData> ingredients = const [],
  int? minutes,
}) => RecipeStepData(
  id: description,
  description: description,
  ingredients: ingredients.lock,
  minutes: minutes,
);

RecipeData recipe(
  List<RecipeStepData> steps, {
  String title = 'Pancakes',
  int? servings = 2,
  String? imageName,
}) => RecipeData(
  id: title,
  title: title,
  servings: servings,
  imageName: imageName,
  steps: steps.lock,
);

void main() {
  group('RecipeData.diff', () {
    test('identical recipes have no changes', () {
      final data = recipe([
        step('Mix', ingredients: [ingredient('flour', 200)]),
      ]);

      expect(data.diff(data), isEmpty);
    });

    test('detects title, servings and image changes', () {
      final changes = recipe(
        [],
        title: 'B',
        servings: 4,
        imageName: 'img',
      ).diff(recipe([], title: 'A', servings: 2));

      expect(
        changes[0],
        isA<TitleChanged>()
            .having((c) => c.before, 'before', 'A')
            .having((c) => c.after, 'after', 'B'),
      );
      expect(
        changes[1],
        isA<ServingsChanged>()
            .having((c) => c.before, 'before', 2)
            .having((c) => c.after, 'after', 4),
      );
      expect(changes[2], isA<ImageChanged>());
    });

    test('inserted step is reported once, later steps stay aligned', () {
      final changes = recipe([
        step('A'),
        step('X'),
        step('B'),
        step('C'),
      ]).diff(recipe([step('A'), step('B'), step('C')]));

      expect(changes, hasLength(1));
      expect(
        changes.single,
        isA<StepAdded>()
            .having((c) => c.stepNumber, 'stepNumber', 2)
            .having((c) => c.step.description, 'description', 'X'),
      );
    });

    test('removed step is reported with its old number', () {
      final changes = recipe([
        step('A'),
        step('C'),
      ]).diff(recipe([step('A'), step('B'), step('C')]));

      expect(
        changes.single,
        isA<StepRemoved>().having((c) => c.stepNumber, 'stepNumber', 2),
      );
    });

    test('rewritten step between anchors is paired as a change', () {
      final changes = recipe([
        step('A'),
        step('B2', minutes: 10),
        step('C'),
      ]).diff(recipe([step('A'), step('B', minutes: 5), step('C')]));

      expect(changes, hasLength(2));
      expect(
        changes[0],
        isA<StepDescriptionChanged>()
            .having((c) => c.stepNumber, 'stepNumber', 2)
            .having((c) => c.before, 'before', 'B')
            .having((c) => c.after, 'after', 'B2'),
      );
      expect(
        changes[1],
        isA<StepDurationChanged>()
            .having((c) => c.before, 'before', 5)
            .having((c) => c.after, 'after', 10),
      );
    });

    test('ingredients are matched by grocery and unit', () {
      final changes =
          recipe([
            step(
              'Mix',
              ingredients: [
                ingredient('milk', 300, UnitEnum.ml),
                ingredient('flour', 250),
                ingredient('egg', 2),
              ],
            ),
          ]).diff(
            recipe([
              step(
                'Mix',
                ingredients: [
                  ingredient('flour', 200),
                  ingredient('milk', 300, UnitEnum.ml),
                  ingredient('salt', 1),
                ],
              ),
            ]),
          );

      expect(
        changes[0],
        isA<IngredientAmountChanged>()
            .having((c) => c.before.amount, 'before', 200)
            .having((c) => c.after.amount, 'after', 250),
      );
      expect(
        changes[1],
        isA<IngredientAdded>().having(
          (c) => c.ingredient.groceryId,
          'groceryId',
          'egg',
        ),
      );
      expect(
        changes[2],
        isA<IngredientRemoved>().having(
          (c) => c.ingredient.groceryId,
          'groceryId',
          'salt',
        ),
      );
    });

    test('unit change is a removal plus an addition', () {
      final changes =
          recipe([
            step('Mix', ingredients: [ingredient('milk', 300, UnitEnum.g)]),
          ]).diff(
            recipe([
              step('Mix', ingredients: [ingredient('milk', 300, UnitEnum.ml)]),
            ]),
          );

      expect(changes.map((c) => c.runtimeType), [
        IngredientAdded,
        IngredientRemoved,
      ]);
    });
  });

  group('groupByStep', () {
    test('merges consecutive changes of the same step only', () {
      final groups = recipe([
        step('A', minutes: 5, ingredients: [ingredient('flour', 200)]),
        step('B', ingredients: [ingredient('milk', 1)]),
      ], title: 'New').diff(recipe([step('A'), step('B')])).groupByStep();

      expect(groups.map((group) => group.length), [1, 2, 1]);
      expect(groups[0].single, isA<TitleChanged>());
      expect(groups[1].map((change) => (change as StepChange).stepNumber), [
        1,
        1,
      ]);
      expect((groups[2].single as StepChange).stepNumber, 2);
    });
  });
}
