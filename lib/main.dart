import 'package:flutter/material.dart';
import 'screens/home_page.dart';

// نقطة البداية لأي تطبيق فلاتر
void main() {
  runApp(const MyApp());
}

// MyApp هي StatefulWidget لأنها لازم "تتذكر" هل الوضع الليلي مفعّل أو لأ
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // متغير بسيط بيخزن حالة الوضع الليلي (false = وضع نهاري)
  bool isDarkMode = false;

  // دالة بتقلب قيمة isDarkMode من true لـ false وبالعكس
  // setState بتقول لفلاتر: "أعد رسم الشاشة لأن فيه تغيير"
  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // بيخفي شريط "Debug" الأحمر
      title: 'Student Profile App',

      // ثيم الوضع النهاري (الألوان الفاتحة)
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF5F0FA),
        primaryColor: const Color(0xFF6C4AB6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C4AB6),
          brightness: Brightness.light,
        ),
      ),

      // ثيم الوضع الليلي (الألوان الغامقة)
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: const Color(0xFF9C7EDC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9C7EDC),
          brightness: Brightness.dark,
        ),
      ),

      // هون بنحدد أي ثيم يتفعل حسب قيمة isDarkMode
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,

      // أول شاشة تفتح هي HomePage
      // وبنبعتلها الدالة toggleTheme وقيمة isDarkMode عشان تقدر تتحكم فيهم
      home: HomePage(
        toggleTheme: toggleTheme,
        isDarkMode: isDarkMode,
      ),
    );
  }
}