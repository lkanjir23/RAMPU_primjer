import 'package:mvvm_primjer/domain/biljeska.dart';
import 'package:sqflite/sqflite.dart';

class BiljeskaDatabase {
  static const _nazivTablice = 'biljeska';
  static const _id = 'id';
  static const _naslov = 'naslov';
  static const _sadrzaj = 'sadrzaj';

  Database? _db;

  bool get isOpen => _db != null;

  Future<void> open() async {
    if (_db != null) return;

    _db = await openDatabase(
      'biljeske.db',
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_nazivTablice(
            $_id INTEGER PRIMARY KEY AUTOINCREMENT,
            $_naslov TEXT NOT NULL,
            $_sadrzaj TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<List<Biljeska>> getAll() async {
    final redovi = await _db!.query(_nazivTablice);
    return [
      for (final red in redovi)
        Biljeska(
          id: red[_id] as int,
          naslov: red[_naslov] as String,
          sadrzaj: red[_sadrzaj] as String,
        ),
    ];
  }

  Future<Biljeska> insert(String naslov, String sadrzaj) async {
    final id = await _db!.insert(_nazivTablice, {
      _naslov: naslov,
      _sadrzaj: sadrzaj,
    });
    return Biljeska(id: id, naslov: naslov, sadrzaj: sadrzaj);
  }

  Future<void> delete(int id) async {
    await _db!.delete(_nazivTablice, where: '$_id = ?', whereArgs: [id]);
  }

  Future<void> close() async {
    final db = _db;
    if (db == null) return;
    await db.close();
    _db = null;
  }
}
