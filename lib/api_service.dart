import 'dart:convert';
import 'package:http/http.dart' as http;

import 'delivery_task_model.dart';

class ApiService {
  // Mock API publik (dummy data)
  final String apiUrl = 'https://jsonplaceholder.typicode.com/todos';

  Future<List<DeliveryTask>> fetchDeliveryTasks() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final List<dynamic> body = jsonDecode(response.body) as List<dynamic>;

        // ubah setiap item JSON menjadi DeliveryTask
        return body
            .map(
              (item) =>
                  DeliveryTask.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      } else {
        throw Exception(
          'Gagal memuat data dari API (status: ${response.statusCode})',
        );
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }
}
