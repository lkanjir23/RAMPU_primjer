import 'package:mvvm_primjer/domain/biljeska.dart';

abstract class BiljeskaRepository {
  Future<List<Biljeska>> dohvatiSve();
  Future<Biljeska> dodaj(String naslov, String sadrzaj);
  Future<void> obrisi(int id);
  Future<void> close();
}
