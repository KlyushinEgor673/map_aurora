import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';


class Points extends ChangeNotifier {
  List<Map<String, dynamic>> values = [];

  Future<Database> _openDB() async {
    var path = await getDatabasesPath();
    String pathDB = join(path, 'map.db');
    Database db = await openDatabase(pathDB, version: 1, onCreate: (Database db, int version){
      db.execute('''
        CREATE TABLE points(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          latitude FLOAT,
          longitude FLOAT
        );
      ''');
    });
    return db;
  }

  Future<void> initValues() async{
    Database db = await _openDB();
    List<Map<String, dynamic>> points = await db.query('points');
    values =  List.from(points);
    notifyListeners();
  }

  Future<void> addPoint(double latitude, double longitude) async{
    Database db = await _openDB();
    int id = await db.insert('points', {'latitude': latitude, 'longitude': longitude});
    values.add({'id': id, 'latitude': latitude, 'longitude': longitude});
    notifyListeners();
  }

  Future<void> deletePoint(int id) async{
    Database db = await _openDB();
    db.delete('points', where: 'id = ?', whereArgs: [id]);
    for (int i = 0; i < values.length; ++i){
      if (values[i]['id'] == id){
        values.removeAt(i);
        notifyListeners();
        return;
      }
    }
  }
}