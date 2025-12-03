import 'package:flutter/material.dart';

import 'api_service.dart';
import 'delivery_task_model.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late Future<List<DeliveryTask>> _tasksFuture;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    // Panggil API sekali saat halaman pertama kali dibuat
    _tasksFuture = _apiService.fetchDeliveryTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LogicTrack - Dashboard'),
      ),
      body: FutureBuilder<List<DeliveryTask>>(
        future: _tasksFuture,
        builder: (context, snapshot) {
          // 1. Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // 2. Error
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Terjadi kesalahan:\n${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          // 3. Data berhasil
          if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            final tasks = snapshot.data!;

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];

                // Card + ListTile (nyambung ke Soal 1)
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: Icon(
                      task.isCompleted
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: task.isCompleted ? Colors.green : Colors.grey,
                    ),
                    title: Text(
                      task.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('ID Tugas: ${task.id}'),
                    trailing: Text(
                      task.isCompleted ? 'Selesai' : 'Proses',
                      style: TextStyle(
                        color: task.isCompleted ? Colors.green : Colors.blue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            );
          }

          // 4. Tidak ada data
          return const Center(
            child: Text('Tidak ada data pengiriman.'),
          );
        },
      ),
    );
  }
}
