import 'package:drift/drift.dart';

@DataClassName('PersonData')
class Persons extends Table {
  IntColumn get id => integer()();
  TextColumn get title => text().nullable()();
  TextColumn get firstName => text()();
  TextColumn get middleName => text().nullable()();
  TextColumn get lastName => text()();
  TextColumn get gender => text()();
  TextColumn get dateOfBirth => text().nullable()();
  TextColumn get dateOfDeath => text().nullable()();
  TextColumn get placeOfBirth => text().nullable()();
  TextColumn get nationality => text().nullable()();
  TextColumn get state => text().nullable()();
  TextColumn get lga => text().nullable()();
  TextColumn get village => text().nullable()();
  TextColumn get homeAddress => text().nullable()();
  TextColumn get currentAddress => text().nullable()();
  TextColumn get occupation => text().nullable()();
  TextColumn get company => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get religion => text().nullable()();
  TextColumn get tribe => text().nullable()();
  TextColumn get maritalStatus => text()();
  TextColumn get bloodGroup => text().nullable()();
  TextColumn get genotype => text().nullable()();
  TextColumn get biography => text().nullable()();
  TextColumn get passport => text().nullable()();
  IntColumn get fatherId => integer().nullable()();
  IntColumn get motherId => integer().nullable()();
  IntColumn get createdBy => integer().nullable()();
  TextColumn get status => text()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('LocalProfileData')
class LocalProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get personId => integer()();
  TextColumn get token => text().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
}
