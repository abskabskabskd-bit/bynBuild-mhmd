import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'data.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    LanguageLearningTab(),
    ProphetsStoriesTab(),
    QuranTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school),
            label: 'تعلم اللغة',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_stories_outlined),
            selectedIcon: Icon(Icons.auto_stories),
            label: 'قصص الأنبياء',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'القرآن الكريم',
          ),
        ],
      ),
    );
  }
}

// ==================== 1. تبويب تعلم اللغات ====================
class LanguageLearningTab extends StatefulWidget {
  const LanguageLearningTab({super.key});

  @override
  State<LanguageLearningTab> createState() => _LanguageLearningTabState();
}

class _LanguageLearningTabState extends State<LanguageLearningTab> {
  final FlutterTts _tts = FlutterTts();
  String _selectedLevel = 'A1';
  int _xp = 0;
  Set<String> _masteredWords = {};

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadProgress();
  }

  Future<void> _initTts() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.45);
  }

  Future<void> _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _xp = prefs.getInt('user_xp') ?? 0;
      _selectedLevel = prefs.getString('user_level') ?? 'A1';
      _masteredWords = (prefs.getStringList('mastered_words') ?? []).toSet();
    });
  }

  Future<void> _saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('user_xp', _xp);
    await prefs.setString('user_level', _selectedLevel);
    await prefs.setStringList('mastered_words', _masteredWords.toList());
  }

  void _toggleMastered(String word) {
    setState(() {
      if (_masteredWords.contains(word)) {
        _masteredWords.remove(word);
        _xp = (_xp - 10).clamp(0, 99999);
      } else {
        _masteredWords.add(word);
        _xp += 10;
      }
    });
    _saveProgress();
  }

  String get _computedRank {
    if (_xp >= 120) return 'C1 - متقدم جداً';
    if (_xp >= 90) return 'B2 - فوق المتوسط';
    if (_xp >= 60) return 'B1 - متوسط';
    if (_xp >= 30) return 'A2 - أساسي';
    return 'A1 - مبتدئ';
  }

  void _openQuickQuiz() {
    final questions = quizDatabase.where((q) => q.level == _selectedLevel).toList();
    final activeList = questions.isEmpty ? quizDatabase : questions;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => QuizSheet(
        questions: activeList,
        onCompleted: (earnedXp) {
          setState(() {
            _xp += earnedXp;
            if (_xp >= 30 && _selectedLevel == 'A1') _selectedLevel = 'A2';
            if (_xp >= 60 && _selectedLevel == 'A2') _selectedLevel = 'B1';
            if (_xp >= 90 && _selectedLevel == 'B1') _selectedLevel = 'B2';
            if (_xp >= 120 && _selectedLevel == 'B2') _selectedLevel = 'C1';
          });
          _saveProgress();
        },
      ),
    );
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final levelVocab = vocabDatabase.where((v) => v.level == _selectedLevel).toList();
    final progressValue = ((_xp % 30) / 30).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('مسار الإتقان اللغوي'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Chip(
              avatar: const Icon(Icons.bolt, color: Colors.amber, size: 18),
              label: Text('$_xp XP', style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Theme.of(context).colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'مستواك الحالي: $_computedRank',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      FilledButton.icon(
                        onPressed: _openQuickQuiz,
                        icon: const Icon(Icons.quiz, size: 18),
                        label: const Text('اختبار الترقية'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: progressValue,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'اجمع النقاط عبر حفظ المفردات واجتياز الاختبارات للوصول السريع إلى C1',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: cefrLevels.map((lvl) {
                final selected = lvl == _selectedLevel;
                return Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: ChoiceChip(
                    label: Text('مستوى $lvl'),
                    selected: selected,
                    onSelected: (_) {
                      setState(() => _selectedLevel = lvl);
                      _saveProgress();
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          ...levelVocab.map((item) {
            final isDone = _masteredWords.contains(item.en);
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Directionality(
                            textDirection: TextDirection.ltr,
                            child: Text(
                              item.en,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'استماع للنطق',
                          onPressed: () => _speak(item.en),
                          icon: const Icon(Icons.volume_up_rounded),
                        ),
                        IconButton(
                          tooltip: 'تحديد كـ متقنة',
                          onPressed: () => _toggleMastered(item.en),
                          icon: Icon(
                            isDone ? Icons.check_circle : Icons.check_circle_outline,
                            color: isDone ? Colors.green : null,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      item.ar,
                      style: TextStyle(
                        fontSize: 16,
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Divider(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: Directionality(
                            textDirection: TextDirection.ltr,
                            child: Text(
                              item.exampleEn,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => _speak(item.exampleEn),
                          icon: const Icon(Icons.record_voice_over, size: 20),
                        ),
                      ],
                    ),
                    Text(
                      item.exampleAr,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey.shade700,
                          ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class QuizSheet extends StatefulWidget {
  final List<QuizQuestion> questions;
  final ValueChanged<int> onCompleted;

  const QuizSheet({
    super.key,
    required this.questions,
    required this.onCompleted,
  });

  @override
  State<QuizSheet> createState() => _QuizSheetState();
}

class _QuizSheetState extends State<QuizSheet> {
  int _qIndex = 0;
  int _score = 0;
  int? _selectedOption;

  void _submitAnswer(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      if (index == widget.questions[_qIndex].correctIndex) {
        _score += 20;
      }
    });

    Future.delayed(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      if (_qIndex + 1 < widget.questions.length) {
        setState(() {
          _qIndex++;
          _selectedOption = null;
        });
      } else {
        widget.onCompleted(_score);
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('أحسنت! حصلت على $_score نقطة XP إضافية')),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = widget.questions[_qIndex];
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'سؤال ${_qIndex + 1} من ${widget.questions.length}',
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: 8),
          Text(
            q.question,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...List.generate(q.options.length, (i) {
            Color? tileColor;
            if (_selectedOption != null) {
              if (i == q.correctIndex) {
                tileColor = Colors.green.shade100;
              } else if (i == _selectedOption) {
                tileColor = Colors.red.shade100;
              }
            }
            return Card(
              color: tileColor,
              child: ListTile(
                title: Text(q.options[i]),
                onTap: () => _submitAnswer(i),
              ),
            );
          }),
        ],
      ),
    );
  }
}

// ==================== 2. تبويب قصص الأنبياء ====================
class ProphetsStoriesTab extends StatefulWidget {
  const ProphetsStoriesTab({super.key});

  @override
  State<ProphetsStoriesTab> createState() => _ProphetsStoriesTabState();
}

class _ProphetsStoriesTabState extends State<ProphetsStoriesTab> {
  final FlutterTts _tts = FlutterTts();

  Future<void> _speakEnglish(String text) async {
    await _tts.stop();
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.45);
    await _tts.speak(text);
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('قصص الأنبياء (ثنائي اللغة)')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: prophetsStories.length,
        itemBuilder: (context, index) {
          final story = prophetsStories[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                child: Text('${index + 1}'),
              ),
              title: Text(
                story.titleAr,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(story.summaryAr),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StoryDetailScreen(
                      story: story,
                      onSpeak: _speakEnglish,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class StoryDetailScreen extends StatelessWidget {
  final ProphetStory story;
  final Future<void> Function(String) onSpeak;

  const StoryDetailScreen({
    super.key,
    required this.story,
    required this.onSpeak,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(story.titleAr)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'القصة بالعربية',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    story.storyAr,
                    style: const TextStyle(fontSize: 16, height: 1.7),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'النص بالإنجليزية للتدريب',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      FilledButton.tonalIcon(
                        onPressed: () => onSpeak(story.storyEn),
                        icon: const Icon(Icons.volume_up),
                        label: const Text('استماع'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(
                      story.storyEn,
                      style: const TextStyle(fontSize: 15, height: 1.6),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: Theme.of(context).colorScheme.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                story.lessonAr,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== 3. تبويب القرآن الكريم ====================
class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<dynamic> _surahs = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchSurahs();
  }

  Future<void> _fetchSurahs() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await http
          .get(Uri.parse('https://api.alquran.cloud/v1/surah'))
          .timeout(const Duration(seconds: 12));
      if (res.statusCode == 200) {
        final decoded = jsonDecode(res.body);
        setState(() {
          _surahs = decoded['data'] ?? [];
          _loading = false;
        });
      } else {
        setState(() {
          _error = 'تعذر تحميل قائمة السور (${res.statusCode})';
          _loading = false;
        });
      }
    } catch (_) {
      setState(() {
        _error = 'لا يوجد اتصال بالإنترنت. تحقق من الشبكة وحاول مجدداً.';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('القرآن الكريم والترجمة')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.wifi_off, size: 48, color: Colors.grey),
                        const SizedBox(height: 12),
                        Text(_error!, textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: _fetchSurahs,
                          child: const Text('إعادة المحاولة'),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.separated(
                  itemCount: _surahs.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final surah = _surahs[index];
                    return ListTile(
                      leading: CircleAvatar(
                        child: Text('${surah['number']}'),
                      ),
                      title: Text(
                        surah['name'] ?? '',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      subtitle: Text(
                        '${surah['englishName']} • آياتها: ${surah['numberOfAyahs']}',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SurahDetailScreen(
                              surahNumber: surah['number'],
                              surahName: surah['name'],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
    );
  }
}

class SurahDetailScreen extends StatefulWidget {
  final int surahNumber;
  final String surahName;

  const SurahDetailScreen({
    super.key,
    required this.surahNumber,
    required this.surahName,
  });

  @override
  State<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends State<SurahDetailScreen> {
  List<dynamic> _arabicAyahs = [];
  List<dynamic> _englishAyahs = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchAyahs();
  }

  Future<void> _fetchAyahs() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final url = Uri.parse(
        'https://api.alquran.cloud/v1/surah/${widget.surahNumber}/editions/quran-uthmani,en.sahih',
      );
      final res = await http.get(url).timeout(const Duration(seconds: 15));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body)['data'] as List<dynamic>;
        setState(() {
          _arabicAyahs = data[0]['ayahs'] ?? [];
          _englishAyahs = data[1]['ayahs'] ?? [];
          _loading = false;
        });
      } else {
        setState(() {
          _error = 'تعذر تحميل الآيات (${res.statusCode})';
          _loading = false;
        });
      }
    } catch (_) {
      setState(() {
        _error = 'تعذر الاتصال بالخادم. تأكد من اتصالك بالإنترنت.';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.surahName)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(_error!),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: _fetchAyahs,
                        child: const Text('إعادة المحاولة'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _arabicAyahs.length,
                  itemBuilder: (context, index) {
                    final ar = _arabicAyahs[index];
                    final en = index < _englishAyahs.length ? _englishAyahs[index] : null;
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              '${ar['text']} ﴿${ar['numberInSurah']}﴾',
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                fontSize: 22,
                                height: 1.8,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (en != null) ...[
                              const Divider(height: 20),
                              Directionality(
                                textDirection: TextDirection.ltr,
                                child: Text(
                                  en['text'] ?? '',
                                  style: TextStyle(
                                    fontSize: 15,
                                    height: 1.5,
                                    color: Colors.grey.shade800,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
