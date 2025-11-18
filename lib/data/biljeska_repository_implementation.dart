import 'package:mvvm_primjer/data/biljeska_db.dart';
import 'package:mvvm_primjer/domain/biljeska.dart';
import 'package:mvvm_primjer/domain/biljeska_repository.dart';

class SqliteBiljeskaRepository implements BiljeskaRepository {
  SqliteBiljeskaRepository(this._database);

  final BiljeskaDatabase _database;

  Future<void> _ensureOpen() async {
    if (!_database.isOpen) {
      await _database.open();
    }
  }

  @override
  Future<List<Biljeska>> dohvatiSve() async {
    await _ensureOpen();
    return _database.getAll();
  }

  @override
  Future<Biljeska> dodaj(String naslov, String sadrzaj) async {
    await _ensureOpen();
    return _database.insert(naslov, sadrzaj);
  }

  @override
  Future<void> obrisi(int id) async {
    await _ensureOpen();
    await _database.delete(id);
  }

  @override
  Future<void> close() async {
    await _database.close();
  }
}
