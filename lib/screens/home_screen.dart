import 'package:flutter/material.dart';
import 'create_activity_screen.dart';
import 'join_activity_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Dumi',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 50),

            /// ➕ СОЗДАТЬ
            SizedBox(
              width: 260,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CreateActivityScreen(),
                    ),
                  );
                },
                child: const Text('Создать активность'),
              ),
            ),

            const SizedBox(height: 20),

            /// 🤝 ПРИСОЕДИНИТЬСЯ
            SizedBox(
              width: 260,
              height: 50,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const JoinActivityScreen(),
                    ),
                  );
                },
                child: const Text('Присоединиться к активности'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
