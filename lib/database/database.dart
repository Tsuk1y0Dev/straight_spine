import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:straight_spine/services/posture_service.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class PostureNote extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get statusIdx => intEnum<PostureStatus>()();
  IntColumn get duration => integer()();
  DateTimeColumn get timestamp => dateTime().withDefault(currentDateAndTime)();
  IntColumn get averageAngle => integer()();
}

@DriftDatabase(tables: [PostureNote])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  Future<int> addToDB({
    required PostureStatus status,
    required int duration,
    required int averageAngle,
  }) {
    return into(postureNote).insert(
      PostureNoteCompanion.insert(
        statusIdx: status,
        duration: duration,
        timestamp: DateTime.now(),
        averageAngle: averageAngle,
      ),
    );
  }

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'posture_database',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }
}
