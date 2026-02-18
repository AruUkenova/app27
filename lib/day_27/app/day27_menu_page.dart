import 'package:flutter/material.dart';
import '../features/counter_history/view/counter_history_page.dart';
import '../features/login/view/login_page.dart';
import '../features/data_loader/bloc/view/data_loader_page.dart';

class Day27MenuPage extends StatelessWidget {
  const Day27MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Day 27 — flutter_bloc')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _MenuButton(
              title: '1) Cubit: Counter + History',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CounterHistoryPage()),
              ),
            ),
            const SizedBox(height: 12),
            _MenuButton(
              title: '2) Bloc: Login Form',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              ),
            ),
            const SizedBox(height: 12),
            _MenuButton(
              title: '3) Bloc: Loading / Success / Error',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DataLoaderPage()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _MenuButton({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onTap,
        child: Text(title, textAlign: TextAlign.center),
      ),
    );
  }
}
