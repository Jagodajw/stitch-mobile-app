import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuestionScreen extends StatefulWidget{
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int points = 0;

  final List<_Quest> quests = [
    _Quest('Zrób 10 przysiadów'),
    _Quest('15 min Fluttera'),
    _Quest('5 min zabawy z Lili'),
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      points = prefs.getInt('points_today') ?? 0;
    });
  }

  Future<void> _markDoneAndAdd(_Quest q, int delta) async {
    if (q.done) return;
    setState(() {
      q.done = true;
      points += delta;
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('points_today', points);
  }

  @override
  Widget build(BuildContext context) {
    final mood = points >= 30 ? '😄' : points >= 10 ? '🙂' : '😶';
    return Scaffold(
      appBar: AppBar(title: const Text('Ohana Quest')),
      body: Column(
        children: [
          const SizedBox(height: 12),
          const Hero(
            tag: 'avatar',
            child: CircleAvatar(
              radius: 44,
              backgroundImage: AssetImage('assets/images/stitch.png'),
            ),
          ),
          const SizedBox(height: 8),
          Text('Humor: $mood  •  Punkty: $points'),
          const Divider(),
          Expanded(
            child: ListView.separated(
              itemCount: quests.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final q = quests[i];
                return ListTile(
                  title: Text(q.title),
                  trailing: q.done
                      ? const Icon(Icons.check, semanticLabel: 'Zrobione')
                      : FilledButton(
                          onPressed: () => _markDoneAndAdd(q, 10),
                          child: const Text('+10'),
                        ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Quest {
  final String title;
  bool done = false;
  _Quest(this.title);
}