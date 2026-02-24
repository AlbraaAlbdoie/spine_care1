import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/scan_model.dart';
import 'package:flutter/foundation.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'spine_care_database.db');
    return await openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(
      '''
      CREATE TABLE IF NOT EXISTS scans(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_email TEXT,
        image_path TEXT,
        class_name TEXT,
        confidence REAL,
        date TEXT
      )
      ''',
    );
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await _onCreate(db, newVersion);
    }
  }

  // Insert a new scan
  Future<int> insertScan(ScanModel scan) async {
    Database db = await database;
    try {
      return await db.insert(
        'scans',
        scan.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      if (kDebugMode) {
        print("Error inserting scan: $e");
      }
      return -1;
    }
  }

  // Get scans for a specific user
  Future<List<ScanModel>> getUserScans(String email) async {
    Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'scans',
      where: 'user_email = ?',
      whereArgs: [email],
      orderBy: 'date DESC', // Newest first
    );

    return List.generate(maps.length, (i) {
      return ScanModel.fromMap(maps[i]);
    });
  }

  // Delete a scan
  Future<void> deleteScan(int id) async {
    Database db = await database;
    await db.delete(
      'scans',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
