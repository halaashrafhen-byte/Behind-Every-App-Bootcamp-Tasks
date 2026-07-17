import 'package:flutter/material.dart';
import 'profile_page.dart';

// HomePage هي StatelessWidget لأنها ما بتحتاج تحتفظ بأي حالة داخلية بنفسها
class HomePage extends StatelessWidget {
  final VoidCallback toggleTheme; // دالة تبديل الوضع الليلي، جاية من MyApp
  final bool isDarkMode;

  const HomePage({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ====== شريط العنوان العلوي (AppBar) ======
      appBar: AppBar(
        title: const Text('Home Page'),
        actions: [
          // زر صغير على يمين الشاشة لتبديل الوضع الليلي
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.wb_sunny : Icons.dark_mode,
            ),
            onPressed: toggleTheme, // بينفذ الدالة اللي إجت من main.dart
          ),
        ],
      ),

      // ====== محتوى الشاشة ======
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // عنوان "Welcome!"
              Text(
                'Welcome!',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 12), // مسافة فاضية بين العناصر

              // جملة وصف قصيرة
              const Text(
                'Discover my journey, education, and the skills I am building as a Flutter developer.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 30),

              // زر "View Profile" اللي بيوديك عالشاشة التانية
              ElevatedButton.icon(
                onPressed: () {
                  // Navigator.push بيفتح شاشة جديدة فوق الحالية
                  // MaterialPageRoute بيحدد الشاشة الجديدة (ProfilePage)
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfilePage(
                        toggleTheme: toggleTheme,
                        isDarkMode: isDarkMode,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.person),
                label: const Text('View Profile'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}