import 'package:flutter/material.dart';
import 'product.dart';

class HomeScreen extends StatelessWidget {
HomeScreen({super.key});
  // 1. Khai báo danh sách dữ liệu mẫu
  final List<Product> products =  [
    Product('iPhone 15 Pro', '28.000.000đ', 'Chip A17 Pro mạnh mẽ, khung Titan.', Colors.blueGrey),
    Product('MacBook Air M3', '32.000.000đ', 'Mỏng nhẹ, pin cực trâu cho sinh viên.', Colors.deepPurple),
    Product('AirPods Pro 2', '5.500.000đ', 'Chống ồn chủ động vượt trội.', Colors.grey),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Apple Store TDMU'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: Icon(Icons.apple, color: products[index].color, size: 40),
              title: Text(
                products[index].name, 
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(products[index].price),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // 2. Thực hiện điều hướng sang màn hình chi tiết
                Navigator.pushNamed(
                  context,
                  '/detail',
                  arguments: products[index], // Truyền dữ liệu đi
                );
              },
            ),
          );
        },
      ),
    );
  }
} // Nhớ đóng ngoặc này để kết thúc Class