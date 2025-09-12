import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Grid Layout Demo'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Определяем размеры и отступы
  static const double itemHeight = 90.0;
  static const double largeItemSize = 300.0;
  static const double smallItemSize = 100.0;
  static const double margin = 5.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Первая строка: один длинный блок
            SizedBox(
              height: itemHeight,
              child: Container(
                margin: const EdgeInsets.all(margin),
                color: Colors.indigo,
              ),
            ),

            // Вторая строка: три блока (центральный — большой)
            SizedBox(
              height: largeItemSize,
              child: Row(
                children: [
                  // Левый блок
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(margin),
                      color: Colors.green,
                    ),
                  ),
                  // Центральный — большой
                  Container(
                    width: largeItemSize,
                    margin: const EdgeInsets.all(margin),
                    color: Colors.green,
                  ),
                  // Правый блок
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(margin),
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),

            // Третья строка: один длинный блок
            SizedBox(
              height: itemHeight,
              child: Container(
                margin: const EdgeInsets.all(margin),
                color: Colors.green,
              ),
            ),

            // Четвёртая строка: три маленьких блока
            SizedBox(
              height: smallItemSize,
              child: Row(
                children: List.generate(
                  3,
                  (index) => Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(margin),
                      color: Colors.green,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}