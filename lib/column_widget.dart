import 'package:flutter/material.dart';

class ColumnWidget extends StatelessWidget {
  const ColumnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contoh Column Widget')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text('Teks Pertama'),
            SizedBox(height: 10),
            Text('Teks Kedua'),
            SizedBox(height: 10),
            Text('Teks Ketiga'),
          ],
        ),
      ),
    );
  }
}
