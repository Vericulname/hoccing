import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'food.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    foodData food = foodData(
      id: '00',
      name: 'Ten mon 1',
      thanhPhan: 'Thanh phan',
    );

    return MaterialApp(
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 100),
          child: SizedBox(
            child: Table(
              children: [
                TableRow(
                  decoration: BoxDecoration(color: Colors.cyan),
                  children: [
                    Tab(text: 'ID: ${food.id}'),
                    Text('dsfds'),
                    Tab(text: 'Ten mon: ${food.name}'),
                  ],
                ),
              ],
            ),
          ),
        ),

        appBar: AppBar(title: Center(child: Text('Côking'))),
      ),
    );
  }
}
