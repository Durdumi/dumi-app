import 'package:flutter/material.dart';

class CreateActivityScreen extends StatefulWidget {
  const CreateActivityScreen({super.key});

  @override
  State<CreateActivityScreen> createState() => _CreateActivityScreenState();
}

class _CreateActivityScreenState extends State<CreateActivityScreen> {
  final _descriptionController = TextEditingController();
  String _selectedActivity = 'Выпить пива';

  final List<String> _activities = [
    'Выпить пива',
    'Выпить чай',
    'Сходить в кино',
    'Хочу поговорить',
    'Покурить',
    'Сходить на "свое"',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Создать активность')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: _selectedActivity,
              items: _activities
                  .map((a) => DropdownMenuItem(value: a, child: Text(a)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedActivity = value!;
                });
              },
              decoration: const InputDecoration(
                labelText: 'Выберите активность',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Описание',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                print('Activity: $_selectedActivity');
                print('Description: ${_descriptionController.text}');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Активность создана (тест)')),
                );
              },
              child: const Text('Создать'),
            ),
          ],
        ),
      ),
    );
  }
}
