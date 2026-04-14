import 'package:flutter/material.dart';
import 'product.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // NHẬN DỮ LIỆU: Lấy object Product thông qua ModalRoute
    final product = ModalRoute.of(context)!.settings.arguments as Product;

    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Icon(Icons.apple, size: 150, color: product.color),
            const SizedBox(height: 20),
            Text(product.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            Text(product.price, style: const TextStyle(fontSize: 22, color: Colors.red)),
            const Divider(height: 40),
            Text(
              product.description,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context), // QUAY LẠI màn hình trước
                icon: const Icon(Icons.backspace),
                label: const Text('QUAY LẠI DANH SÁCH'),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(15)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}