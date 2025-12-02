import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../../models/medication.dart';

class MedicationDatabaseService {
  static const String _databaseName = 'medications.db';
  static const int _databaseVersion = 3;
  static const String tableMedications = 'medications';
  
  static const String columnId = 'id';
  static const String columnName = 'name';
  static const String columnDosage = 'dosage';
  static const String columnMedicineType = 'medicineType';
  static const String columnTimeSlots = 'timeSlots';
  static const String columnCustomTimes = 'customTimes';
  static const String columnDays = 'days';
  static const String columnWhenToEat = 'whenToEat';
  static const String columnStartDate = 'startDate';
  static const String columnEndDate = 'endDate';
  static const String columnNotificationOption = 'notificationOption';
  static const String columnIsDefaultOption = 'isDefaultOption';
  static const String columnIsVibrateEnabled = 'isVibrateEnabled';
  static const String columnSelectedRingtone = 'selectedRingtone';
  static const String columnLocalRingtonePath = 'localRingtonePath';
  static const String columnCreatedAt = 'createdAt';
  static const String columnIsSpeakTitleEnabled = 'isSpeakTitleEnabled';
  static const String columnRecordedVoicePath = 'recordedVoicePath';

  static Database? _database;
  static MedicationDatabaseService? _instance;

  MedicationDatabaseService._();

  static Future<MedicationDatabaseService> getInstance() async {
    _instance ??= MedicationDatabaseService._();
    _database ??= await _instance!._initDatabase();
    return _instance!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, _databaseName);
    
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableMedications (
        $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnName TEXT NOT NULL,
        $columnDosage TEXT NOT NULL,
        $columnMedicineType TEXT NOT NULL,
        $columnTimeSlots TEXT NOT NULL,
        $columnCustomTimes TEXT,
        $columnDays INTEGER NOT NULL DEFAULT 1,
        $columnWhenToEat TEXT NOT NULL DEFAULT 'Before eating',
        $columnStartDate TEXT NOT NULL,
        $columnEndDate TEXT NOT NULL,
        $columnNotificationOption TEXT NOT NULL DEFAULT 'Alarm and Notification',
        $columnIsDefaultOption INTEGER NOT NULL DEFAULT 1,
        $columnIsVibrateEnabled INTEGER NOT NULL DEFAULT 1,
        $columnSelectedRingtone TEXT NOT NULL DEFAULT 'Default Ringtone',
        $columnLocalRingtonePath TEXT,
        $columnCreatedAt TEXT NOT NULL,
        isSpeakTitleEnabled INTEGER NOT NULL DEFAULT 0,
        recordedVoicePath TEXT
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Add the customTimes column
      await db.execute('ALTER TABLE $tableMedications ADD COLUMN $columnCustomTimes TEXT');
    }
    // Add columns for new features in version 3
    if (oldVersion < 3) {
      await db.execute('ALTER TABLE $tableMedications ADD COLUMN isSpeakTitleEnabled INTEGER DEFAULT 0');
      await db.execute('ALTER TABLE $tableMedications ADD COLUMN recordedVoicePath TEXT');
    }
  }

  // Insert a medication
  Future<int> insertMedication(Medication medication) async {
    try {
      final db = _database ?? await _initDatabase();
      return await db.insert(tableMedications, medication.toMap());
    } catch (e) {
      print('Error inserting medication into database: $e');
      print('Medication data: ${medication.toMap()}');
      rethrow;
    }
  }

  // Get all medications
  Future<List<Medication>> getAllMedications() async {
    final db = _database ?? await _initDatabase();
    final List<Map<String, dynamic>> maps = await db.query(tableMedications);
    
    return List.generate(maps.length, (i) {
      return Medication.fromMap(maps[i]);
    });
  }

  // Get a medication by id
  Future<Medication?> getMedicationById(int id) async {
    final db = _database ?? await _initDatabase();
    final List<Map<String, dynamic>> maps = await db.query(
      tableMedications,
      where: '$columnId = ?',
      whereArgs: [id],
    );
    
    if (maps.isNotEmpty) {
      return Medication.fromMap(maps.first);
    }
    return null;
  }

  // Update a medication
  Future<int> updateMedication(Medication medication) async {
    final db = _database ?? await _initDatabase();
    return await db.update(
      tableMedications,
      medication.toMap(),
      where: '$columnId = ?',
      whereArgs: [medication.id],
    );
  }

  // Delete a medication
  Future<int> deleteMedication(int id) async {
    final db = _database ?? await _initDatabase();
    return await db.delete(
      tableMedications,
      where: '$columnId = ?',
      whereArgs: [id],
    );
  }

  // Close the database
  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}