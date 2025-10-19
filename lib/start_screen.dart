import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/images/stitch.png', width: 200,),
                const SizedBox(height: 80),
                const Text('Kliknij aby rozpocząć!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 30),
                OutlinedButton.icon( onPressed: () => context.go('/question'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white),
                    textStyle: const TextStyle(fontSize: 28),
                  ),
                 icon: const Icon(Icons.arrow_right_alt_outlined, size: 32, color: Colors.white,),
                 label: const Text("Start")),

              ],
            ),
          );}
}