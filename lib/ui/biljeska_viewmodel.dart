import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:mvvm_primjer/domain/biljeska.dart';
import 'package:mvvm_primjer/domain/biljeska_repository.dart';

class BiljeskaListViewModel extends ChangeNotifier {
  BiljeskaListViewModel(this._repository);

  final BiljeskaRepository _repository;

  List<Biljeska> _biljeske = [];
  List<Biljeska> get biljeske => List.unmodifiable(_biljeske);

  bool _ucitavanje = false;
  bool get ucitavanje => _ucitavanje;
  String? _greska;
  String? get greska => _greska;

  Future<void> ucitaj() async {
    _ucitavanje = true;
    _greska = null;
    notifyListeners();

    try {
      _biljeske = await _repository.dohvatiSve();
    } catch (e) {
      _greska = 'Neuspjelo ucitavanje: $e';
    } finally {
      _ucitavanje = false;
      notifyListeners();
    }
  }

  Future<void> dodaj(String naslov, String sadrzaj) async {
    _greska = null;
    notifyListeners();

    try {
      final nova = await _repository.dodaj(naslov, sadrzaj);
      _biljeske.add(nova);
    } catch (e) {
      _greska = 'Neuspjelo dodavanje: $e';
    } finally {
      notifyListeners();
    }
  }

  Future<void> obrisi(int id) async {
    _greska = null;
    notifyListeners();

    try {
      await _repository.obrisi(id);
      _biljeske.removeWhere((b) => b.id == id);
    } catch (e) {
      _greska = 'Neuspjelo brisanje: $e';
    } finally {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    unawaited(_repository.close());
    super.dispose();
  }
}
