import 'package:flutter/material.dart';
import 'package:mvvm_primjer/data/biljeska_db.dart';
import 'package:mvvm_primjer/data/biljeska_repository_implementation.dart';
import 'package:mvvm_primjer/ui/biljeska_screen.dart';
import 'package:mvvm_primjer/ui/biljeska_viewmodel.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const BiljeskaApp());
}

class BiljeskaApp extends StatelessWidget {
  const BiljeskaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BiljeskaListViewModel(
        SqliteBiljeskaRepository(BiljeskaDatabase()),
      ),
      child: const MaterialApp(
        home: BiljeskaListScreen(),
      ),
    );
  }
}
