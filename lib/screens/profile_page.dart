import 'package:flutter/material.dart';

// ProfilePage هي StatefulWidget لأنها بتحتاج تتذكر
// هل قائمة "Skills" ظاهرة أو مخفية (زر Hide Skills)
class ProfilePage extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const ProfilePage({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // متغير بيتحكم بإظهار أو إخفاء قائمة المهارات
  bool showSkills = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // زر الرجوع (السهم) بيظهر تلقائياً لأننا وصلنا لهالشاشة عن طريق Navigator.push
        title: const Text('My Profile'),
      ),
      body: SingleChildScrollView(
        // SingleChildScrollView بتخلي الشاشة قابلة للتمرير إذا المحتوى طويل
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ====== اسم الطالب والمسمى الوظيفي ======
            const Text(
              'Hala Al Hennawi',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'Flutter Developer',
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 20),

            // ====== كرت "About me" ======
            _buildCard(
              context,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'About me',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _infoRow('Age', '21'),
                  _infoRow('University', 'Al-Aqsa | University'),
                  _infoRow('Major', 'Management Information System (MIS)'),
                  const SizedBox(height: 12),
                  const Text('Bio', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  const Text('I am a Management Information Systems student with a strong interest in technology and application development.I am currently taking a Flutter development course at Palestine Polytechnic University called “Behind Every App Bootcamp.”'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ====== كرت "Skills" ======
            _buildCard(
              context,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'My Skills',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),

                  // إذا showSkills = true بنعرض القائمة، غير هيك ما منعرضها
                  if (showSkills) ...[
                    const Text('Flutter'),
                    const Text('UX UI Design'),
                    const Text('Data Analysis'),
                    const SizedBox(height: 12),
                  ],

                  // زر إظهار / إخفاء المهارات
                  OutlinedButton.icon(
                    onPressed: () {
                      // setState بتحدث الشاشة فوراً بعد تغيير القيمة
                      setState(() {
                        showSkills = !showSkills;
                      });
                    },
                    icon: Icon(
                      showSkills ? Icons.visibility_off : Icons.visibility,
                      size: 18,
                    ),
                    label: Text(showSkills ? 'Hide Skills' : 'Show Skills'),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ودجت مساعدة بترجع "كرت" رمادي فاتح بحواف دائرية
  // بستخدمها مرتين (About me و Skills) عشان ما أكرر نفس الكود
  Widget _buildCard(BuildContext context, {required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.white.withOpacity(0.06)
            : Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: child,
    );
  }

  // ودجت مساعدة بترجع سطر فيه عنوان على اليسار وقيمة على اليمين
  // مثال: Age .......... 21
  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(value),
        ],
      ),
    );
  }
}