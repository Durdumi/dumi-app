import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/activity.dart';

class JoinActivityScreen extends StatelessWidget {
  const JoinActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Присоединиться')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('activities')
            .where('isActive', isEqualTo: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Ошибка загрузки'));
          }

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final activities = snapshot.data!.docs
              .map((doc) => Activity.fromFirestore(
                    doc.id,
                    doc.data() as Map<String, dynamic>,
                  ))
              .toList();

          if (activities.isEmpty) {
            return const Center(
              child: Text('Пока нет доступных активностей'),
            );
          }

          return ListView.builder(
            itemCount: activities.length,
            itemBuilder: (context, index) {
              final activity = activities[index];
              return Card(
                child: ListTile(
                  title: Text(activity.type),
                  subtitle: Text(activity.description),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Скоро тут будет экран активности 👀'),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
