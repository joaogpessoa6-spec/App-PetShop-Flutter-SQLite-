import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../models/pet.dart';
import '../models/consulta.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;
  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('petshop.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final docsDir = await getApplicationDocumentsDirectory();
    final path = join(docsDir.path, fileName);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE pets (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        breed TEXT NOT NULL,
        ownerName TEXT NOT NULL,
        phone TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE consultas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        petId INTEGER NOT NULL,
        serviceType TEXT NOT NULL,
        dateTime TEXT NOT NULL,
        notes TEXT,
        FOREIGN KEY(petId) REFERENCES pets(id) ON DELETE CASCADE
      )
    ''');
  }

  // Pet CRUD
  Future<int> insertPet(Pet pet) async {
    final db = await instance.database;
    return await db.insert('pets', pet.toMap());
  }

  Future<List<Pet>> getPets() async {
    final db = await instance.database;
    final maps = await db.query('pets', orderBy: 'name');
    return maps.map((m) => Pet.fromMap(m)).toList();
  }

  Future<int> updatePet(Pet pet) async {
    final db = await instance.database;
    return await db.update('pets', pet.toMap(), where: 'id = ?', whereArgs: [pet.id]);
  }

  Future<int> deletePet(int id) async {
    final db = await instance.database;
    return await db.delete('pets', where: 'id = ?', whereArgs: [id]);
  }

  Future<Pet?> getPetById(int id) async {
    final db = await instance.database;
    final maps = await db.query('pets', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return Pet.fromMap(maps.first);
  }

  // Consulta CRUD
  Future<int> insertConsulta(Consulta c) async {
    final db = await instance.database;
    return await db.insert('consultas', c.toMap());
  }

  Future<List<Consulta>> getConsultasByPet(int petId) async {
    final db = await instance.database;
    final maps = await db.query('consultas', where: 'petId = ?', whereArgs: [petId], orderBy: 'dateTime DESC');
    return maps.map((m) => Consulta.fromMap(m)).toList();
  }

  Future<int> deleteConsulta(int id) async {
    final db = await instance.database;
    return await db.delete('consultas', where: 'id = ?', whereArgs: [id]);
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
