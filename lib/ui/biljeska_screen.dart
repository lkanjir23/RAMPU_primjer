import 'package:flutter/material.dart';
import 'package:mvvm_primjer/ui/biljeska_viewmodel.dart';
import 'package:provider/provider.dart';

class BiljeskaListScreen extends StatefulWidget {
  const BiljeskaListScreen({super.key});

  @override
  State<BiljeskaListScreen> createState() => _BiljeskaListScreenState();
}

class _BiljeskaListScreenState extends State<BiljeskaListScreen> {
  final _naslovController = TextEditingController();
  final _sadrzajController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BiljeskaListViewModel>().ucitaj();
    });
  }

  @override
  void dispose() {
    _naslovController.dispose();
    _sadrzajController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<BiljeskaListViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Bilješke')),
      body: viewModel.ucitavanje
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                if (viewModel.greska != null)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.error_outline, color: Colors.red),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            viewModel.greska!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: ListView.builder(
                    itemCount: viewModel.biljeske.length,
                    itemBuilder: (context, index) {
                      final biljeska = viewModel.biljeske[index];
                      return ListTile(
                        title: Text(biljeska.naslov),
                        subtitle: Text(biljeska.sadrzaj),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => viewModel.obrisi(biljeska.id),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(30),
                  child: Column(
                    children: [
                      TextField(
                        controller: _naslovController,
                        decoration: const InputDecoration(labelText: 'Naslov'),
                      ),
                      const SizedBox(height: 30),
                      TextField(
                        controller: _sadrzajController,
                        decoration: const InputDecoration(labelText: 'Sadržaj'),
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.all(25.0),
                        child: FilledButton(
                          onPressed: () async {
                            if (_naslovController.text.isEmpty ||
                                _sadrzajController.text.isEmpty) {
                              return;
                            }
                            final notifier = context
                                .read<BiljeskaListViewModel>();
                            await notifier.dodaj(
                              _naslovController.text,
                              _sadrzajController.text,
                            );
                            if (!mounted || notifier.greska != null) return;
                            _naslovController.clear();
                            _sadrzajController.clear();
                          },
                          child: const Text('Dodaj bilješku'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
