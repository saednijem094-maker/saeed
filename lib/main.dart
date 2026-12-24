import 'package:flutter/material.dart';

void main() => runApp(const LifeHubApp());

const navy = Color(0xFF080D1B);
const panel = Color(0xFF111B30);
const electricBlue = Color(0xFF258BFF);

class LifeHubApp extends StatelessWidget {
  const LifeHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LIFE HUB',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: navy,
        colorScheme: ColorScheme.fromSeed(
          seedColor: electricBlue,
          brightness: Brightness.dark,
          surface: panel,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selected = 0;
  final pages = const [
    HomePage(),
    ExplorePage(),
    ReelsPage(),
    MessagesPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[selected]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF0B1222),
        indicatorColor: electricBlue.withValues(alpha: .20),
        selectedIndex: selected,
        onDestinationSelected: (i) => setState(() => selected = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.explore_outlined), label: 'استكشف'),
          NavigationDestination(icon: Icon(Icons.play_circle_outline), label: 'Reels'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'الرسائل'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'حسابي'),
        ],
      ),
    );
  }
}

class PageFrame extends StatelessWidget {
  final String title;
  final Widget child;
  const PageFrame({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) => CustomScrollView(
    slivers: [
      SliverAppBar(
        pinned: true,
        backgroundColor: navy,
        title: Row(children: [
          Container(
            width: 34, height: 34,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              gradient: const LinearGradient(colors: [Color(0xFF31B5FF), Color(0xFF2454DC)]),
            ),
            alignment: Alignment.center,
            child: const Text('L', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 21)),
          ),
          const SizedBox(width: 10),
          const Text('LIFE HUB', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5)),
        ]),
        actions: [
          IconButton(onPressed: () => showMessage(context, 'الإشعارات ستُفعّل عند ربط Firebase'), icon: const Icon(Icons.notifications_none)),
        ],
      ),
      SliverToBoxAdapter(child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          child,
        ]),
      )),
    ],
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'كل عالمك، بمكان واحد.',
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('اكتشف أفكاراً جديدة، شارك لحظاتك، وتواصل مع العالم.', style: TextStyle(color: Colors.white70, height: 1.6)),
      const SizedBox(height: 20),
      const Text('القصص', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      SizedBox(height: 82, child: ListView(scrollDirection: Axis.horizontal, children: const [
        StoryBubble(label: 'قصتك', icon: Icons.add),
        StoryBubble(label: 'محمد', letter: 'م'),
        StoryBubble(label: 'ريم', letter: 'ر'),
        StoryBubble(label: 'أحمد', letter: 'أ'),
        StoryBubble(label: 'ليان', letter: 'ل'),
      ])),
      const SizedBox(height: 22),
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        const Text('آخر المنشورات', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        TextButton.icon(onPressed: () => showMessage(context, 'سيُضاف النشر بعد ربط الحسابات والتخزين'), icon: const Icon(Icons.add), label: const Text('منشور')),
      ]),
      const PostCard(name: 'محمد خالد', letter: 'م', text: 'البدايات الصغيرة تصنع إنجازات كبيرة. ✨ شاركونا أهدافكم لهذا الأسبوع!', likes: '128'),
      const PostCard(name: 'ريم عادل', letter: 'ر', text: 'مساحة جديدة للأفكار والإبداع 💙', likes: '86'),
    ]),
  );
}

class StoryBubble extends StatelessWidget {
  final String label;
  final String? letter;
  final IconData? icon;
  const StoryBubble({super.key, required this.label, this.letter, this.icon});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(end: 14),
    child: Column(children: [
      Container(width: 53, height: 53,
        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: electricBlue, width: 2), color: panel),
        alignment: Alignment.center,
        child: icon != null ? Icon(icon, color: electricBlue) : Text(letter ?? '', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
      const SizedBox(height: 5),
      Text(label, style: const TextStyle(fontSize: 11, color: Colors.white70)),
    ]),
  );
}

class PostCard extends StatefulWidget {
  final String name, letter, text, likes;
  const PostCard({super.key, required this.name, required this.letter, required this.text, required this.likes});
  @override
  State<PostCard> createState() => _PostCardState();
}
class _PostCardState extends State<PostCard> {
  bool liked = false;
  @override
  Widget build(BuildContext context) => Card(
    color: panel, margin: const EdgeInsets.only(bottom: 14),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: const BorderSide(color: Color(0xFF1D2B47))),
    child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        CircleAvatar(backgroundColor: electricBlue, child: Text(widget.letter, style: const TextStyle(color: Colors.white))),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(widget.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          const Text('منشور تجريبي', style: TextStyle(fontSize: 11, color: Colors.white54)),
        ])),
        const Icon(Icons.more_horiz, color: Colors.white54),
      ]),
      const SizedBox(height: 14),
      Text(widget.text, style: const TextStyle(height: 1.6)),
      const SizedBox(height: 12),
      Container(height: 125, width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(13),
          gradient: const RadialGradient(colors: [Color(0xFF1D91C9), Color(0xFF102B55), Color(0xFF10172D)]),
        ),
        alignment: Alignment.center,
        child: const Text('LIFE HUB', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, letterSpacing: 4)),
      ),
      Row(children: [
        IconButton(onPressed: () => setState(() => liked = !liked), icon: Icon(liked ? Icons.favorite : Icons.favorite_border, color: liked ? Colors.pinkAccent : Colors.white70)),
        Text('${int.parse(widget.likes) + (liked ? 1 : 0)}', style: const TextStyle(color: Colors.white70)),
        const SizedBox(width: 16),
        IconButton(onPressed: () => showMessage(context, 'التعليقات ستُفعّل عند ربط قاعدة البيانات'), icon: const Icon(Icons.mode_comment_outlined, color: Colors.white70)),
        IconButton(onPressed: () => showMessage(context, 'المشاركة ستُفعّل لاحقاً'), icon: const Icon(Icons.share_outlined, color: Colors.white70)),
      ]),
    ])),
  );
}

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(title: 'استكشف', child: Column(children: const [
    InfoTile(icon: Icons.search, title: 'البحث', subtitle: 'ابحث عن أشخاص ومحتوى ومجتمعات'),
    InfoTile(icon: Icons.groups_outlined, title: 'المجتمعات', subtitle: 'اكتشف مجموعات حسب اهتماماتك'),
    InfoTile(icon: Icons.trending_up, title: 'الرائج', subtitle: 'المواضيع الأكثر تداولاً'),
  ]));
}
class ReelsPage extends StatelessWidget {
  const ReelsPage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(title: 'الفيديوهات القصيرة', child: Container(
    height: 430, decoration: BoxDecoration(borderRadius: BorderRadius.circular(22), gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF164C83), Color(0xFF10172D), Color(0xFF321F65)])),
    child: const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.play_circle_outline, size: 70, color: Colors.white),
      SizedBox(height: 12), Text('مساحة Reels', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
      Text('سيتم تفعيل رفع وتشغيل الفيديوهات في المرحلة التالية', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70)),
    ])),
  ));
}
class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(title: 'الرسائل', child: const Column(children: [
    InfoTile(icon: Icons.chat_bubble_outline, title: 'محادثاتك', subtitle: 'ستظهر محادثاتك هنا بعد تسجيل الدخول'),
    InfoTile(icon: Icons.call_outlined, title: 'المكالمات', subtitle: 'المكالمات الصوتية والمرئية ضمن خطة التطوير'),
  ]));
}
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(title: 'ملفي الشخصي', child: Column(children: [
    const CircleAvatar(radius: 42, backgroundColor: electricBlue, child: Icon(Icons.person, size: 48)),
    const SizedBox(height: 12),
    const Text('مستخدم LIFE HUB', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
    const Text('أهلاً بك في عالمك الرقمي', style: TextStyle(color: Colors.white60)),
    const SizedBox(height: 20),
    const InfoTile(icon: Icons.bookmark_outline, title: 'المحفوظات', subtitle: 'منشوراتك المحفوظة'),
    const InfoTile(icon: Icons.settings_outlined, title: 'الإعدادات', subtitle: 'الحساب والخصوصية واللغة'),
  ]));
}
class InfoTile extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  const InfoTile({super.key, required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Card(
    color: panel, margin: const EdgeInsets.only(bottom: 10),
    child: ListTile(leading: Icon(icon, color: electricBlue), title: Text(title), subtitle: Text(subtitle, style: const TextStyle(color: Colors.white60))),
  );
}
void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), behavior: SnackBarBehavior.floating));
}
