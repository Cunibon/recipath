import 'package:drift/drift.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:recipath/application_constants.dart';
import 'package:recipath/data/recipe_shopping_data/recipe_shopping_data.dart';
import 'package:recipath/drift/database.dart';
import 'package:recipath/repos/recipe_shopping/recipe_shopping_repo.dart';

class RecipeShoppingRepoDrift extends RecipeShoppingRepo {
  RecipeShoppingRepoDrift(super.db);

  @override
  $RecipeShoppingTableTable get table => db.recipeShoppingTable;

  @override
  SimpleSelectStatement<$RecipeShoppingTableTable, RecipeShoppingTableData>
  get baseQuery {
    final query = db.select(table);

    query.orderBy([
      (u) => OrderingTerm(expression: u.date, mode: OrderingMode.desc),
    ]);
    return query;
  }

  @override
  Future<List<RecipeShoppingTableData>> getNotUploaded() async {
    return await (db.select(
      table,
    )..where((tbl) => tbl.uploaded.equals(false))).get();
  }

  @override
  Stream<bool> hasNotUploaded() {
    return (db.select(table)
          ..where((tbl) => tbl.uploaded.equals(false))
          ..limit(1))
        .watchSingleOrNull()
        .map((e) => e != null);
  }

  @override
  Future<IMap<String, RecipeShoppingData>> get() async {
    final rows = await baseQuery.get();
    return {
      for (final row in rows) row.id: RecipeShoppingData.fromTableData(row),
    }.lock;
  }

  @override
  Stream<IMap<String, RecipeShoppingData>> stream() {
    return baseQuery.watch().map((rows) {
      return {
        for (final row in rows) row.id: RecipeShoppingData.fromTableData(row),
      }.lock;
    });
  }

  @override
  Future<IMap<String, RecipeShoppingData>> getForId(String recipeId) async {
    final result = await db
        .customSelect(
          '''
    WITH RECURSIVE recipe_lineage AS (
      SELECT id, parent
      FROM ${db.recipeTable.actualTableName}
      WHERE id = ?

      UNION ALL

      SELECT r.id, r.parent
      FROM ${db.recipeTable.actualTableName} r
      JOIN recipe_lineage rl ON rl.parent = r.id
    )
    SELECT rs.*
    FROM ${table.actualTableName} rs
    JOIN recipe_lineage rl ON rs.${table.recipeId.name} = rl.id
    ORDER BY rs.${table.date.name} DESC
    ''',
          variables: [Variable<String>(recipeId)],
          readsFrom: {table, db.recipeTable},
        )
        .get();

    return {
      for (final row in result)
        row.read<String>('id'): RecipeShoppingData.fromTableData(
          RecipeShoppingTableData.fromJson({...row.data, uploadedKey: true}),
        ),
    }.lock;
  }

  @override
  Future<void> add(RecipeShoppingData newData) async {
    await db.into(table).insertOnConflictUpdate(newData.toTableCompanion());
  }

  @override
  Future<void> delete(String id) async {
    await (db.delete(table)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> clear() async {
    await db.delete(table).go();
  }
}
