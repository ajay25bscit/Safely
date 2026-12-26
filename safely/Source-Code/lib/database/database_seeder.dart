import 'package:sqflite/sqflite.dart';

import '../../utils/constants.dart';
import 'seed_data/categories_seed.dart';
import 'seed_data/quiz_seed.dart';
import 'seed_data/tips_seed.dart';
import 'seed_data/topics_children_seniors.dart';
import 'seed_data/topics_personal_women.dart';
import 'seed_data/topics_public_consumer.dart';
import 'seed_data/topics_road_emergency.dart';
import 'seed_data/topics_work_cyber.dart';

/// Seeds the local SQLite database with SAFELY content.
///
/// Seeding is idempotent and versioned through the `app_meta` table. A content
/// bump only needs [AppConstants.seedVersion] to be increased; rows are updated
/// in place so that bookmarks and learning progress are preserved.
class DatabaseSeeder {
  DatabaseSeeder._();

  static const String seedVersionKey = 'seed_version';

  static Future<void> seedIfNeeded(Database db) async {
    final rows = await db.query(
      'app_meta',
      columns: ['value'],
      where: 'key = ?',
      whereArgs: [seedVersionKey],
      limit: 1,
    );
    if (rows.isNotEmpty && rows.first['value'] == AppConstants.seedVersion) {
      return;
    }

    await db.transaction((txn) async {
      await _seedAll(txn);
      await txn.insert('app_meta', {
        'key': seedVersionKey,
        'value': AppConstants.seedVersion,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    });
  }

  static Future<void> _seedAll(Transaction txn) async {
    await _upsertRows(txn, 'categories', kCategoriesSeed);
    await _upsertRows(txn, 'safety_tips', kSafetyTipsSeed);

    final topicMaps = <Map<String, Object?>>[];
    for (final source in <List<Map<String, Object?>>>[
      kPersonalAndWomenTopics,
      kChildrenAndSeniorTopics,
      kWorkAndCyberTopics,
      kPublicAndConsumerTopics,
      kRoadAndEmergencyTopics,
    ]) {
      for (final topic in source) {
        topicMaps.add({
          ...topic,
          'last_reviewed': AppConstants.contentLastReviewed,
        });
      }
    }
    await _upsertRows(txn, 'topics', topicMaps);

    final quizMaps = kQuizSeedRows.map(_quizRowToMap).toList(growable: false);
    await _upsertRows(txn, 'quiz_questions', quizMaps);
  }

  static Map<String, Object?> _quizRowToMap(List<Object> row) {
    if (row.length != 15) {
      throw StateError('Invalid quiz seed row length: ${row.length}');
    }
    return {
      'id': row[0],
      'category_id': row[1],
      'question_en': row[2],
      'question_ta': row[3],
      'option1_en': row[4],
      'option2_en': row[5],
      'option3_en': row[6],
      'option4_en': row[7],
      'option1_ta': row[8],
      'option2_ta': row[9],
      'option3_ta': row[10],
      'option4_ta': row[11],
      'correct_answer': row[12],
      'explanation_en': row[13],
      'explanation_ta': row[14],
    };
  }

  /// Updates an existing row by primary key, or inserts it when absent.
  ///
  /// This avoids `INSERT OR REPLACE`, which deletes and re-inserts a row and
  /// would trigger `ON DELETE CASCADE` on bookmarks and progress.
  static Future<void> _upsertRows(
    DatabaseExecutor db,
    String table,
    List<Map<String, Object?>> rows,
  ) async {
    if (rows.isEmpty) return;
    final columns = rows.first.keys.toList(growable: false);
    final updateColumns = columns.where((c) => c != 'id').toList();
    final columnList = columns.join(', ');
    final placeholders = List.filled(columns.length, '?').join(', ');
    final setClause = updateColumns.map((c) => '$c = ?').join(', ');

    for (final row in rows) {
      if (!columns.every(row.containsKey)) {
        throw StateError('Inconsistent columns while seeding $table');
      }
      final values = columns.map((c) => row[c]).toList(growable: false);
      final updateValues = <Object?>[
        ...updateColumns.map((c) => row[c]),
        row['id'],
      ];
      final updated = await db.rawUpdate(
        'UPDATE $table SET $setClause WHERE id = ?',
        updateValues,
      );
      if (updated == 0) {
        await db.rawInsert(
          'INSERT INTO $table ($columnList) VALUES ($placeholders)',
          values,
        );
      }
    }
  }
}
