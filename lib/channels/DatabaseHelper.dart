import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final _databaseName = "MyDatabase.db";
  static final _databaseVersion = 1;

  // أسماء الجداول
  static final tableGrades = 'syrian_grades';
  static final tableSubjects = 'syrian_subjects';

  // أعمدة جدول الدرجات (Grades)
  static final columnGradeId = 'id';
  static final columnGradeLevel = 'level';
  static final columnGradeIsActive = 'isActive';

  // أعمدة جدول المواد (Subjects)
  static final columnSubjectId = 'id';
  static final columnSubjectNameEn = 'nameEn';

  // جعل هذه الفئة singleton (مفردة)
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // تهيئة قاعدة البيانات
  _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(path,
        version: _databaseVersion, onCreate: _onCreate);
  }

  // إنشاء الجداول
  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableGrades (
        $columnGradeId TEXT PRIMARY KEY,
        $columnGradeLevel INTEGER,
        $columnGradeIsActive INTEGER
      )
    ''');
    await db.execute('''
      CREATE TABLE $tableSubjects (
        $columnSubjectId TEXT PRIMARY KEY,
        $columnSubjectNameEn TEXT
      )
    ''');
    // يمكنك إضافة باقي الجداول هنا (SyrianUnit, SyrianTopic, SyrianLesson, SyrianExercise)
  }

  // الدوال المشابهة لكود Kotlin:
  // (لاحظ أنها تستخدم لغة SQL مباشرة داخل دوال Dart)
  Future<List<Map<String, dynamic>>> getAllGrades() async {
    Database db = await instance.database;
    return await db.query(
      tableGrades,
      where: '$columnGradeIsActive = ?',
      whereArgs: [1],
      orderBy: '$columnGradeLevel ASC',
    );
  }

  Future<Map<String, dynamic>?> getGradeById(String gradeId) async {
    Database db = await instance.database;
    var result = await db.query(
      tableGrades,
      where: '$columnGradeId = ?',
      whereArgs: [gradeId],
    );
    return result.isNotEmpty ? result.first : null;
  }

  Future<int> insertGrade(Map<String, dynamic> grade) async {
    Database db = await instance.database;
    return await db.insert(tableGrades, grade,
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  // يمكنك إضافة دوال التحديث والحذف والإدخال المتعدد هنا
}