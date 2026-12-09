import 'package:drift/drift.dart';
import 'package:family_tree_mobile/core/database/gallery_table.dart';

@DataClassName('DocumentaryData')
class Documentaries extends Table {
  IntColumn get id => integer()();
  IntColumn get personId => integer().nullable()();
  TextColumn get title => text()();
  TextColumn get content => text().nullable()();
  // Reuses StringListConverter defined in gallery_table.dart
  TextColumn get photos => text().map(const StringListConverter())();
  TextColumn get videoUrl => text().nullable()();
  TextColumn get document => text().nullable()();
  TextColumn get publishedDate => text().nullable()();
  TextColumn get status => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
