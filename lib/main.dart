
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const LamstiApp());

class LamstiApp extends StatelessWidget {
  const LamstiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'لمستي',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB88A44),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF10131C),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class Quote {
  final String text;
  final String category;
  Quote(this.text, this.category);
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  String category = 'الكل';
  String search = '';
  final searchController = TextEditingController();
  final customController = TextEditingController();

  final List<String> categories = [
    'الكل', 'حكمة', 'حب', 'حزن', 'أمل', 'دعاء', 'صداقة'
  ];

  final List<Quote> quotes = [
    Quote('ما عند الله أجمل مما نتمنى.', 'أمل'),
    Quote('اللهم ارزقنا راحة القلب وجميل الأقدار.', 'دعاء'),
    Quote('بعض القلوب وطن، وإن ابتعدت.', 'حب'),
    Quote('الصمت أحيانًا يحكي ما تعجز عنه الكلمات.', 'حكمة'),
    Quote('كن لطيفًا، فكل قلب يخوض معركة لا تراها.', 'حكمة'),
    Quote('سيأتي الفرج في الوقت الذي يختاره الله.', 'أمل'),
    Quote('ليس كل غياب نسيانًا، ولا كل صمت جفاء.', 'حزن'),
    Quote('الصديق الحقيقي أمان في هيئة إنسان.', 'صداقة'),
    Quote('اللهم اجبر خواطرنا جبرًا يليق بكرمك.', 'دعاء'),
    Quote('أحب الأرواح التي تمنح الحياة طمأنينة.', 'حب'),
    Quote('وراء كل صبر جميل عوض أجمل.', 'أمل'),
    Quote('سلام على من يزرع الخير دون انتظار.', 'حكمة'),
    Quote('بعض الوجع لا يُقال، لكنه يُرى في العيون.', 'حزن'),
    Quote('اللهم بارك لنا فيما أعطيت، وارزقنا الرضا.', 'دعاء'),
    Quote('القلوب النقية لا تتقن إلا الوفاء.', 'صداقة'),
    Quote('اختر سلامك، ولو خالفت الجميع.', 'حكمة'),
  ];

  final Set<String> favorites = {};
  final List<String> myQuotes = [];

  List<Quote> get visibleQuotes {
    final all = [
      ...quotes,
      ...myQuotes.map((q) => Quote(q, 'عباراتي')),
    ];

    return all.where((q) {
      final matchesCategory =
          category == 'الكل' || q.category == category;
      final matchesSearch =
          q.text.contains(search.trim());
      final matchesTab =
          tab != 1 || favorites.contains(q.text);
      return matchesCategory && matchesSearch && matchesTab;
    }).toList();
  }

  void copyQuote(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تم نسخ العبارة بنجاح ✨'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void addQuote() {
    customController.clear();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('اكتب عبارتك الخاصة'),
        content: TextField(
          controller: customController,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: 'اكتب شيئًا من لمستك...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () {
              final text = customController.text.trim();
              if (text.isNotEmpty) {
                setState(() => myQuotes.insert(0, text));
                Navigator.pop(context);
                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(
                    content: Text('أُضيفت عبارتك إلى لمستي'),
                  ),
                );
              }
            },
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    customController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = visibleQuotes;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'لمستي ✨',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'اكتب عبارتك',
            onPressed: addQuote,
            icon: const Icon(Icons.edit_note_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 18),
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF393047),
                    Color(0xFF202637),
                  ],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: const Color(0xFFB88A44).withOpacity(0.45),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'كلمات تشبهك',
                    style: TextStyle(
                      color: Color(0xFFE8C78F),
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'عبارات جميلة، ومشاعر تجد طريقها إلى القلب.',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: searchController,
                textAlign: TextAlign.right,
                onChanged: (value) => setState(() => search = value),
                decoration: InputDecoration(
                  hintText: 'ابحث عن عبارة...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: const Color(0xFF1C202C),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 46,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final item = categories[index];
                  return ChoiceChip(
                    label: Text(item),
                    selected: category == item,
                    onSelected: (_) => setState(() => category = item),
                    selectedColor: const Color(0xFFB88A44),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: items.isEmpty
                  ? const Center(
                      child: Text('لا توجد عبارات هنا حتى الآن 🌷'),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final quote = items[index];
                        final saved = favorites.contains(quote.text);

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1B202B),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.07),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                children: [
                                  IconButton(
                                    tooltip: 'نسخ العبارة',
                                    onPressed: () => copyQuote(quote.text),
                                    icon: const Icon(
                                      Icons.copy_rounded,
                                      color: Color(0xFFE8C78F),
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'حفظ العبارة',
                                    onPressed: () {
                                      setState(() {
                                        if (saved) {
                                          favorites.remove(quote.text);
                                        } else {
                                          favorites.add(quote.text);
                                        }
                                      });
                                    },
                                    icon: Icon(
                                      saved
                                          ? Icons.favorite_rounded
                                          : Icons.favorite_border_rounded,
                                      color: saved
                                          ? Colors.pinkAccent
                                          : Colors.white70,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    quote.category,
                                    style: const TextStyle(
                                      color: Color(0xFFE8C78F),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                quote.text,
                                textAlign: TextAlign.right,
                                style: const TextStyle(
                                  fontSize: 18,
                                  height: 1.8,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF191D28),
        selectedIndex: tab,
        onDestinationSelected: (value) {
          setState(() {
            tab = value;
            category = 'الكل';
            search = '';
            searchController.clear();
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_rounded),
            label: 'العبارات',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_rounded),
            label: 'المحفوظات',
          ),
        ],
      ),
    );
  }
}
