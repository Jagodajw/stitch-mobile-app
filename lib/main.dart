import 'package:flutter/material.dart';
import 'package:mobileapp/question_screen.dart';
import 'package:mobileapp/quiz.dart';
import 'package:go_router/go_router.dart';

void main() => runApp(const OhanaApp());

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, __) => const Quiz()),
    GoRoute(path: '/question', builder: (_, __) => const QuestionScreen()),
  ],
);


class OhanaApp extends StatelessWidget {
  const OhanaApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
    );
  }
}
