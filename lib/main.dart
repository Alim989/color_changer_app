import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ویجت اصلی برنامه
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // حذف نوار تست از بالای صفحه
      home: ColorChangerPage(),
    );
  }
}

// صفحه‌ای که قابلیت تغییر حالت (رنگ) دارد
class ColorChangerPage extends StatefulWidget {
  const ColorChangerPage({super.key});

  @override
  State<ColorChangerPage> createState() => _ColorChangerPageState();
}

class _ColorChangerPageState extends State<ColorChangerPage> {
  // این متغیر رنگ پس‌زمینه را ذخیره می‌کند (رنگ پیش‌فرض: سفید)
  Color _backgroundColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // رنگ پس‌زمینه صفحه از متغیر خوانده می‌شود
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: const Text('برنامه تغییر رنگ پس‌زمینه'),
        centerTitle: true,
        backgroundColor: Colors.black12,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // متن راهنما
            const Text(
              'روی یک دکمه کلیک کنید:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            // دکمه سبز
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green, // رنگ خود دکمه
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              onPressed: () {
                // این دستور باعث می‌شود صفحه با رنگ جدید بازسازی شود
                setState(() {
                  _backgroundColor = Colors.green;
                });
              },
              child: const Text(
                'سبز',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),

            const SizedBox(height: 15), // فاصله بین دو دکمه

            // دکمه آبی
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // رنگ خود دکمه
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              onPressed: () {
                setState(() {
                  _backgroundColor = Colors.blue;
                });
              },
              child: const Text(
                'آبی',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),

            const SizedBox(height: 15),

            // دکمه بازنشانی (سفید)
            OutlinedButton(
              onPressed: () {
                setState(() {
                  _backgroundColor = Colors.white;
                });
              },
              child: const Text('پاک کردن (سفید)'),
            ),
          ],
        ),
      ),
    );
  }
}