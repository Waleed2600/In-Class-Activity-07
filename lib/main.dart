import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => MoodModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood Toggle Challenge',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class MoodModel extends ChangeNotifier {
  String _currentMood = '😊'; // Default emoji
  final Map<String, int> _moodCounter = {
    'Happy': 0,
    'Sad': 0,
    'Excited': 0,
  };
  final List<String> _moodHistory = [];

  // Getters
  String get currentMood => _currentMood;
  Map<String, int> get moodCounter => Map.unmodifiable(_moodCounter);
  List<String> get moodHistory => List.unmodifiable(_moodHistory);

  // Background color based on current mood
  Color get backgroundColor {
    switch (_currentMood) {
      case '😊':
        return Colors.yellow.shade100;
      case '😢':
        return Colors.blue.shade100;
      case '🤩':
        return Colors.orange.shade100;
      default:
        return Colors.white;
    }
  }

  // Add mood to history (keep only last 3)
  void _addToHistory(String moodName) {
    _moodHistory.insert(0, moodName);
    if (_moodHistory.length > 3) {
      _moodHistory.removeLast();
    }
  }

  // Mood setter methods
  void setHappy() {
    _currentMood = '😊';
    _moodCounter['Happy'] = _moodCounter['Happy']! + 1;
    _addToHistory('Happy 😊');
    notifyListeners();
  }

  void setSad() {
    _currentMood = '😢';
    _moodCounter['Sad'] = _moodCounter['Sad']! + 1;
    _addToHistory('Sad 😢');
    notifyListeners();
  }

  void setExcited() {
    _currentMood = '🤩';
    _moodCounter['Excited'] = _moodCounter['Excited']! + 1;
    _addToHistory('Excited 🤩');
    notifyListeners();
  }

  // Random mood selector
  void randomMood() {
    final random = Random();
    final moodOptions = [setHappy, setSad, setExcited];
    final selectedMood = moodOptions[random.nextInt(moodOptions.length)];
    selectedMood();
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodModel>(
      builder: (context, moodModel, child) {
        return Scaffold(
          backgroundColor: moodModel.backgroundColor,
          appBar: AppBar(
            title: const Text('Mood Toggle Challenge'),
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          ),
          body: const Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'How are you feeling?',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 30),
                MoodDisplay(),
                SizedBox(height: 40),
                MoodButtons(),
                SizedBox(height: 30),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: MoodCounter()),
                    SizedBox(width: 20),
                    Expanded(child: MoodHistory()),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class MoodDisplay extends StatelessWidget {
  const MoodDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodModel>(
      builder: (context, moodModel, child) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.3),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Text(
            moodModel.currentMood,
            style: const TextStyle(fontSize: 80),
          ),
        );
      },
    );
  }
}

class MoodButtons extends StatelessWidget {
  const MoodButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Main mood buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton.icon(
              onPressed: () {
                Provider.of<MoodModel>(context, listen: false).setHappy();
              },
              icon: const Text('😊', style: TextStyle(fontSize: 20)),
              label: const Text('Happy'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow.shade200,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Provider.of<MoodModel>(context, listen: false).setSad();
              },
              icon: const Text('😢', style: TextStyle(fontSize: 20)),
              label: const Text('Sad'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade200,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Provider.of<MoodModel>(context, listen: false).setExcited();
              },
              icon: const Text('🤩', style: TextStyle(fontSize: 20)),
              label: const Text('Excited'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade200,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        // Random mood button
        ElevatedButton.icon(
          onPressed: () {
            Provider.of<MoodModel>(context, listen: false).randomMood();
          },
          icon: const Text('🎲', style: TextStyle(fontSize: 20)),
          label: const Text('Random Mood'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple.shade200,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
          ),
        ),
      ],
    );
  }
}

class MoodCounter extends StatelessWidget {
  const MoodCounter({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodModel>(
      builder: (context, moodModel, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.2),
                spreadRadius: 1,
                blurRadius: 3,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Mood Count',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              ...moodModel.moodCounter.entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(entry.key),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          entry.value.toString(),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }
}

class MoodHistory extends StatelessWidget {
  const MoodHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodModel>(
      builder: (context, moodModel, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.2),
                spreadRadius: 1,
                blurRadius: 3,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Recent Moods',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              if (moodModel.moodHistory.isEmpty)
                const Text(
                  'No history yet',
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.grey,
                  ),
                )
              else
                ...moodModel.moodHistory.asMap().entries.map((entry) {
                  final index = entry.key;
                  final mood = entry.value;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            mood,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
            ],
          ),
        );
      },
    );
  }
}
