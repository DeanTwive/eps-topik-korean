import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'models/vocabulary.dart';
import 'models/category.dart';
import 'models/user_progress.dart';
import 'models/consonant.dart';
import 'models/enums.dart';
import 'models/alphabet_item.dart';
import 'data/alphabet_data.dart';
import 'screens/home_screen.dart';
import 'package:confetti/confetti.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ESP Korean Reviewer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        fontFamily: 'Roboto',
        textTheme: const TextTheme(
          headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(fontSize: 16),
          bodyMedium: TextStyle(fontSize: 14),
        ),
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: CupertinoPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),
      ),
      home: const AppWrapper(),
    );
  }
}

class AppWrapper extends StatefulWidget {
  const AppWrapper({super.key});

  @override
  State<AppWrapper> createState() => _AppWrapperState();
}

class _AppWrapperState extends State<AppWrapper> {
  // Sample data - in a real app, this would come from a database or API
  late List<Vocabulary> vocabularies = [];
  late List<Category> categories = [];
  late List<Consonant> consonants = [];
  late List<AlphabetItem> alphabetItems = [];
  late UserProgress userProgress;

  @override
  void initState() {
    super.initState();
    _initializeData().then((_) {
      setState(() {});
    });
  }

  Future<void> _initializeData() async {
    // Load vocabulary from JSON
    final String jsonString = await rootBundle.loadString('assets/vocabulary.json');
    final List<dynamic> jsonData = json.decode(jsonString);

    vocabularies = jsonData.map((item) => Vocabulary(
      koreanWord: item['koreanWord'],
      englishTranslation: item['englishTranslation'],
      pronunciationGuide: item['pronunciationGuide'],
      category: item['category'],
      difficultyLevel: DifficultyLevel.values.firstWhere(
        (e) => e.toString().split('.').last == item['difficultyLevel'],
        orElse: () => DifficultyLevel.beginner,
      ),
    )).toList();

    // Create categories based on vocabulary data
    final categoryMap = <String, int>{};
    for (final vocab in vocabularies) {
      categoryMap[vocab.category] = (categoryMap[vocab.category] ?? 0) + 1;
    }

    categories = categoryMap.entries.map((entry) => Category(
      id: entry.key,
      name: entry.key[0].toUpperCase() + entry.key.substring(1),
      description: '${entry.key} vocabulary',
      iconPath: 'assets/icons/${entry.key}.png',
      totalWords: entry.value,
      learnedWords: 0,
    )).toList();

    // Add alphabet category
    categories.add(Category(
      id: 'alphabet',
      name: 'Alphabet',
      description: 'Korean alphabet letters',
      iconPath: 'assets/icons/alphabet.png',
      totalWords: allAlphabet.length,
      learnedWords: 0,
    ));

    consonants = [
      Consonant(
        character: 'ㄱ',
        name: 'Giyeok',
        pronunciationAudioPath: 'assets/audio/giyeok.mp3',
        exampleWords: ['가다 (to go)', '고기 (meat)', '기차 (train)'],
      ),
      Consonant(
        character: 'ㄷ',
        name: 'Digeut',
        pronunciationAudioPath: 'assets/audio/digeut.mp3',
        exampleWords: ['다리 (leg)', '도서관 (library)', '두부 (tofu)'],
      ),
      Consonant(
        character: 'ㅂ',
        name: 'Bieup',
        pronunciationAudioPath: 'assets/audio/bieup.mp3',
        exampleWords: ['바다 (sea)', '비빔밥 (bibimbap)', '부산 (Busan)'],
      ),
      Consonant(
        character: 'ㅈ',
        name: 'Jieut',
        pronunciationAudioPath: 'assets/audio/jieut.mp3',
        exampleWords: ['자동차 (car)', '주스 (juice)', '지하철 (subway)'],
      ),
      Consonant(
        character: 'ㅅ',
        name: 'Siot',
        pronunciationAudioPath: 'assets/audio/siot.mp3',
        exampleWords: ['사과 (apple)', '소금 (salt)', '시계 (watch)'],
      ),
      Consonant(
        character: 'ㅁ',
        name: 'Mieum',
        pronunciationAudioPath: 'assets/audio/mieum.mp3',
        exampleWords: ['마늘 (garlic)', '물고기 (fish)', '미역 (seaweed)'],
      ),
      Consonant(
        character: 'ㄴ',
        name: 'Nieun',
        pronunciationAudioPath: 'assets/audio/nieun.mp3',
        exampleWords: ['나무 (tree)', '노래 (song)', '니트 (knit)'],
      ),
      Consonant(
        character: 'ㄹ',
        name: 'Rieul',
        pronunciationAudioPath: 'assets/audio/rieul.mp3',
        exampleWords: ['라면 (ramen)', '로봇 (robot)', '리본 (ribbon)'],
      ),
    ];

    alphabetItems = allAlphabet;

    userProgress = UserProgress(
      totalWordsLearned: 5,
      totalConsonantsMastered: 0,
      currentStreak: 3,
      longestStreak: 7,
      achievements: ['First Steps', 'Consistent Learner'],
      sessionHistory: [],
    );
  }

  void _onVocabularyUpdated(Vocabulary updatedVocab) {
    setState(() {
      final index = vocabularies.indexWhere(
        (vocab) => vocab.koreanWord == updatedVocab.koreanWord,
      );
      if (index != -1) {
        vocabularies[index] = updatedVocab;
      }
    });
  }

  void _onConsonantUpdated(Consonant updatedConsonant) {
    setState(() {
      final index = consonants.indexWhere(
        (consonant) => consonant.character == updatedConsonant.character,
      );
      if (index != -1) {
        consonants[index] = updatedConsonant;
      }
    });
  }

  void _onProgressUpdated(UserProgress updatedProgress) {
    setState(() {
      userProgress = updatedProgress;
    });
  }

  void _onAlphabetItemUpdated(AlphabetItem updatedItem) {
    setState(() {
      final index = alphabetItems.indexWhere(
        (item) => item.koreanLetter == updatedItem.koreanLetter,
      );
      if (index != -1) {
        alphabetItems[index] = updatedItem;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (vocabularies.isEmpty) {
      return MaterialApp(
        title: 'ESP Korean Reviewer',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
          fontFamily: 'Roboto',
          textTheme: const TextTheme(
            headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            bodyLarge: TextStyle(fontSize: 16),
            bodyMedium: TextStyle(fontSize: 14),
          ),
          pageTransitionsTheme: const PageTransitionsTheme(
            builders: {
              TargetPlatform.android: CupertinoPageTransitionsBuilder(),
              TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
            },
          ),
        ),
        home: const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }
    return HomeScreen(
      vocabularies: vocabularies,
      categories: categories,
      consonants: consonants,
      alphabetItems: alphabetItems,
      userProgress: userProgress,
      onVocabularyUpdated: _onVocabularyUpdated,
      onConsonantUpdated: _onConsonantUpdated,
      onAlphabetItemUpdated: _onAlphabetItemUpdated,
      onProgressUpdated: _onProgressUpdated,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
