import 'dart:math';

import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:recipath/data/recipe_data/recipe_change.dart';
import 'package:recipath/data/recipe_data/recipe_data.dart';
import 'package:recipath/data/recipe_step_data/recipe_step_data.dart';
import 'package:recipath/data/recipe_step_data/recipe_step_data_diff.dart';

extension RecipeDataDiff on RecipeData {
  IList<RecipeChange> diff(RecipeData older) {
    final changes = <RecipeChange>[
      if (older.title != title) TitleChanged(before: older.title, after: title),
      if (older.servings != servings)
        ServingsChanged(before: older.servings, after: servings),
      if (older.imageName != imageName) const ImageChanged(),
      ..._diffSteps(older.steps),
    ];

    return changes.lock;
  }

  List<RecipeChange> _diffSteps(IList<RecipeStepData> older) {
    final lcs = List.generate(
      older.length + 1,
      (_) => List.filled(steps.length + 1, 0),
    );
    for (var i = older.length - 1; i >= 0; i--) {
      for (var j = steps.length - 1; j >= 0; j--) {
        lcs[i][j] = older[i].description == steps[j].description
            ? lcs[i + 1][j + 1] + 1
            : max(lcs[i + 1][j], lcs[i][j + 1]);
      }
    }

    final changes = <RecipeChange>[];
    final removed = <int>[];
    final added = <int>[];

    void flushGap() {
      final paired = min(removed.length, added.length);
      for (var k = 0; k < paired; k++) {
        changes.addAll(
          steps[added[k]].diff(older[removed[k]], stepNumber: added[k] + 1),
        );
      }
      for (final index in removed.skip(paired)) {
        changes.add(StepRemoved(stepNumber: index + 1, step: older[index]));
      }
      for (final index in added.skip(paired)) {
        changes.add(StepAdded(stepNumber: index + 1, step: steps[index]));
      }
      removed.clear();
      added.clear();
    }

    var i = 0;
    var j = 0;
    while (i < older.length && j < steps.length) {
      if (older[i].description == steps[j].description) {
        flushGap();
        changes.addAll(steps[j].diff(older[i], stepNumber: j + 1));
        i++;
        j++;
      } else if (lcs[i + 1][j] >= lcs[i][j + 1]) {
        removed.add(i++);
      } else {
        added.add(j++);
      }
    }
    while (i < older.length) {
      removed.add(i++);
    }
    while (j < steps.length) {
      added.add(j++);
    }
    flushGap();

    return changes;
  }
}
