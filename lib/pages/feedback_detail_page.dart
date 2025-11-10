// lib/pages/feedback_detail_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_navigation_demo/models/feedback_model.dart';
import 'package:intl/intl.dart';

class FeedbackDetailPage extends StatelessWidget {
  final FeedbackModel feedback;

  const FeedbackDetailPage({super.key, required this.feedback});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Terkirim')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Center(
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.green,
                      child: Icon(Icons.check, color: Colors.white, size: 30),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Center(
                    child: Text('Umpan Balik Diterima!',
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold)),
                  ),
                  const Divider(height: 32),
                  _buildDetailRow('Dari', feedback.name),
                  _buildDetailRow('Pesan', feedback.message),
                  _buildDetailRow(
                    'Waktu',
                    DateFormat('EEEE, d MMMM yyyy, HH:mm', 'id_ID')
                        .format(feedback.timestamp),
                  ),
                  const SizedBox(height: 32),
                  Center(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Kembali'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style:
              const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
