import 'package:flutter/material.dart';

void main() => runApp(const NoorAlQuranApp());

const gold = Color(0xFFD6AE55);
const bg = Color(0xFF101010);
const panel = Color(0xFF1B1B1B);

class NoorAlQuranApp extends StatelessWidget {
  const NoorAlQuranApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'نور القرآن',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: gold, secondary: gold, surface: panel,
        ),
        fontFamily: 'Arial',
        appBarTheme: const AppBarTheme(
          backgroundColor: bg, foregroundColor: gold, centerTitle: true,
        ),
      ),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int tab = 0;
  final pages = const [
    HomePage(), QuranPage(), PrayerPage(), AzkarPage(), TasbeehPage(),
  ];
  final titles = ['نور القرآن', 'القرآن الكريم', 'مواقيت الصلاة', 'الأذكار', 'المسبحة'];
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(titles[tab], style: const TextStyle(fontWeight: FontWeight.bold)),
          actions: [IconButton(
            tooltip: 'الإعدادات',
            onPressed: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const SettingsPage())),
            icon: const Icon(Icons.settings_outlined),
          )],
        ),
        body: pages[tab],
        bottomNavigationBar: NavigationBar(
          backgroundColor: panel,
          indicatorColor: gold.withOpacity(.18),
          selectedIndex: tab,
          onDestinationSelected: (v) => setState(() => tab = v),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
            NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'القرآن'),
            NavigationDestination(icon: Icon(Icons.mosque_outlined), selectedIcon: Icon(Icons.mosque), label: 'الصلاة'),
            NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'الأذكار'),
            NavigationDestination(icon: Icon(Icons.radio_button_checked), selectedIcon: Icon(Icons.radio_button_checked), label: 'المسبحة'),
          ],
        ),
      ),
    );
  }
}

class GoldCard extends StatelessWidget {
  final Widget child;
  const GoldCard({super.key, required this.child});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity, padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: panel, borderRadius: BorderRadius.circular(18),
      border: Border.all(color: gold.withOpacity(.35)),
    ), child: child,
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      GoldCard(child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: const [
        Icon(Icons.nightlight_round, color: gold, size: 38),
        SizedBox(height: 10),
        Text('بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
          textAlign: TextAlign.center, style: TextStyle(fontSize: 23, color: gold, height: 1.8)),
        SizedBox(height: 6),
        Text('نورٌ يرافقك في كل يوم', style: TextStyle(color: Colors.white70)),
      ])),
      const SizedBox(height: 16),
      const GoldCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('الصلاة القادمة', style: TextStyle(color: gold, fontSize: 16)),
        SizedBox(height: 8),
        Text('سيتم تحديدها حسب موقعك', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        SizedBox(height: 5),
        Text('فعّل إذن الموقع واضبط طريقة حساب مواقيت الصلاة من الإعدادات.',
          style: TextStyle(color: Colors.white60)),
      ])),
      const SizedBox(height: 18),
      const Text('أقسام التطبيق', style: TextStyle(color: gold, fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Wrap(spacing: 10, runSpacing: 10, children: const [
        FeatureTile(icon: Icons.menu_book, label: 'القرآن الكريم'),
        FeatureTile(icon: Icons.access_time, label: 'مواقيت الصلاة'),
        FeatureTile(icon: Icons.favorite, label: 'الأذكار'),
        FeatureTile(icon: Icons.radio_button_checked, label: 'المسبحة'),
        FeatureTile(icon: Icons.explore, label: 'اتجاه القبلة'),
        FeatureTile(icon: Icons.notifications_active, label: 'التنبيهات'),
        FeatureTile(icon: Icons.translate, label: 'التفسير والترجمة'),
      ]),
      const SizedBox(height: 18),
      const Text('تنبيه: هذه نسخة أولية للتصميم. يلزم ربط مصادر القرآن ومواقيت الصلاة المعتمدة قبل النشر.',
        style: TextStyle(color: Colors.orangeAccent, height: 1.5)),
    ],
  );
}

class FeatureTile extends StatelessWidget {
  final IconData icon; final String label;
  const FeatureTile({super.key, required this.icon, required this.label});
  @override
  Widget build(BuildContext context) => SizedBox(
    width: (MediaQuery.of(context).size.width - 54) / 2,
    child: GoldCard(child: Column(children: [
      Icon(icon, color: gold, size: 28), const SizedBox(height: 8),
      Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)),
    ])),
  );
}

class QuranPage extends StatelessWidget {
  const QuranPage({super.key});
  static const surahs = ['الفاتحة','البقرة','آل عمران','النساء','المائدة','الأنعام','الأعراف','الأنفال','التوبة','يونس'];
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const Text('اختر السورة', style: TextStyle(color: gold, fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      ...List.generate(surahs.length, (i) => Card(
        color: panel, child: ListTile(
          leading: CircleAvatar(backgroundColor: gold.withOpacity(.18), child: Text('${i+1}', style: const TextStyle(color: gold))),
          title: Text('سورة ${surahs[i]}'),
          trailing: const Icon(Icons.chevron_left, color: gold),
          onTap: () => Navigator.push(context, MaterialPageRoute(
            builder: (_) => SurahPlaceholder(name: surahs[i]))),
        ),
      )),
      const Text('قائمة تجريبية مختصرة؛ ستُستبدل بفهرس القرآن الكامل ومصدر موثوق للنص والتلاوة.',
        style: TextStyle(color: Colors.orangeAccent)),
    ],
  );
}

class SurahPlaceholder extends StatelessWidget {
  final String name;
  const SurahPlaceholder({super.key, required this.name});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('سورة $name')),
    body: const Center(child: Padding(
      padding: EdgeInsets.all(24),
      child: Text('سيتم عرض نص القرآن بالرسم العثماني هنا بعد ربط قاعدة بيانات موثوقة ومراجعتها. لا تستخدم هذه الشاشة كمصحف قبل إضافة النص المعتمد.',
        textAlign: TextAlign.center, style: TextStyle(fontSize: 18, height: 1.8)),
    )),
  );
}

class PrayerPage extends StatelessWidget {
  const PrayerPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const GoldCard(child: Column(children: [
      Icon(Icons.location_on_outlined, color: gold, size: 34),
      SizedBox(height: 8), Text('مواقيت الصلاة', style: TextStyle(color: gold, fontSize: 22)),
      SizedBox(height: 8), Text('لم يتم حساب المواقيت بعد', style: TextStyle(fontSize: 18)),
      Text('نحتاج إذن الموقع واختيار طريقة الحساب لضمان دقة المواقيت.',
        textAlign: TextAlign.center, style: TextStyle(color: Colors.white60)),
    ])),
    const SizedBox(height: 12),
    for (final p in ['الفجر','الشروق','الظهر','العصر','المغرب','العشاء'])
      Card(color: panel, child: ListTile(
        leading: const Icon(Icons.mosque, color: gold),
        title: Text(p), trailing: const Text('--:--', style: TextStyle(color: gold)),
      )),
    const Text('الأوقات المعروضة مؤقتة وليست مواقيت فعلية.', style: TextStyle(color: Colors.orangeAccent)),
    const SizedBox(height: 16),
    GoldCard(child: ListTile(
      leading: const Icon(Icons.explore, color: gold),
      title: const Text('اتجاه القبلة'),
      subtitle: const Text('سيُفعّل باستخدام الموقع ومستشعرات الجهاز.'),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QiblaPage())),
    )),
  ]);
}

class QiblaPage extends StatelessWidget {
  const QiblaPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('اتجاه القبلة')),
    body: const Center(child: Padding(
      padding: EdgeInsets.all(24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.explore, size: 90, color: gold),
        SizedBox(height: 18),
        Text('اتجاه القبلة غير متاح في النسخة الأولية',
          style: TextStyle(fontSize: 18), textAlign: TextAlign.center),
        SizedBox(height: 8),
        Text('يلزم تفعيل الموقع والبوصلة ومعايرة مستشعرات الهاتف.',
          textAlign: TextAlign.center, style: TextStyle(color: Colors.white60)),
      ]),
    )),
  );
}

class AzkarPage extends StatelessWidget {
  const AzkarPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: const [
    Text('الأذكار', style: TextStyle(color: gold, fontSize: 22, fontWeight: FontWeight.bold)),
    SizedBox(height: 12),
    GoldCard(child: Text('أذكار الصباح', style: TextStyle(fontSize: 19, color: gold))),
    SizedBox(height: 10),
    GoldCard(child: Text('أذكار المساء', style: TextStyle(fontSize: 19, color: gold))),
    SizedBox(height: 10),
    GoldCard(child: Text('أذكار بعد الصلاة', style: TextStyle(fontSize: 19, color: gold))),
    SizedBox(height: 16),
    Text('سيتم إضافة نصوص الأذكار كاملة مع عدد التكرار والتخريج من مصادر موثوقة.',
      style: TextStyle(color: Colors.orangeAccent, height: 1.5)),
  ]);
}

class TasbeehPage extends StatefulWidget {
  const TasbeehPage({super.key});
  @override
  State<TasbeehPage> createState() => _TasbeehPageState();
}
class _TasbeehPageState extends State<TasbeehPage> {
  int count = 0;
  String phrase = 'سبحان الله';
  @override
  Widget build(BuildContext context) => Center(child: Padding(
    padding: const EdgeInsets.all(24),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Text('المسبحة الإلكترونية', style: TextStyle(color: gold, fontSize: 23, fontWeight: FontWeight.bold)),
      const SizedBox(height: 20),
      DropdownButton<String>(
        value: phrase, dropdownColor: panel,
        items: ['سبحان الله','الحمد لله','الله أكبر','أستغفر الله','لا إله إلا الله']
          .map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
        onChanged: (v) => setState(() => phrase = v!),
      ),
      const SizedBox(height: 24),
      Container(width: 210, height: 210,
        decoration: BoxDecoration(shape: BoxShape.circle, color: panel, border: Border.all(color: gold, width: 3)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('$count', style: const TextStyle(color: gold, fontSize: 54, fontWeight: FontWeight.bold)),
          Text(phrase, style: const TextStyle(fontSize: 18)),
        ]),
      ),
      const SizedBox(height: 24),
      ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: gold, foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 16)),
        onPressed: () => setState(() => count++),
        child: const Text('تسبيح', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      ),
      TextButton(onPressed: () => setState(() => count = 0),
        child: const Text('تصفير العداد', style: TextStyle(color: Colors.white70))),
    ]),
  ));
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(padding: const EdgeInsets.all(16), children: const [
        GoldCard(child: Text('الإعدادات والتفضيلات', style: TextStyle(color: gold, fontSize: 20))),
        ListTile(leading: Icon(Icons.notifications_outlined, color: gold), title: Text('تنبيهات الصلاة'), subtitle: Text('سيتم تفعيلها بعد ربط خدمة التنبيهات.')),
        ListTile(leading: Icon(Icons.calculate_outlined, color: gold), title: Text('طريقة حساب الصلاة'), subtitle: Text('سيتم إضافة خيارات طرق الحساب.')),
        ListTile(leading: Icon(Icons.translate, color: gold), title: Text('التفسير والترجمة'), subtitle: Text('سيتم إضافة مصادر معتمدة وحقوق الاستخدام.')),
        ListTile(leading: Icon(Icons.privacy_tip_outlined, color: gold), title: Text('سياسة الخصوصية'), subtitle: Text('يجب إعداد صفحة سياسة خصوصية قبل النشر.')),
      ]),
    ),
  );
}
