import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:intl/intl.dart';

import 'NoteModel.dart';

class ViewNotePage extends StatelessWidget {
  final NoteModel note;
  const ViewNotePage({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    String _formatDate(String? dateString) {
      if (dateString == null || dateString.isEmpty) return "No Date";
      try {
        final date = DateTime.parse(dateString);
        return DateFormat('dd MMM yyyy, hh:mm a').format(date);
      } catch (e) {
        return "Invalid Date";
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Note Details", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      backgroundColor: Colors.deepPurple.shade100,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              note.title ?? "No Title",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _formatDate(note.createdAt),
              style: TextStyle(
                fontSize: 14,
                color: Colors.deepPurple.shade700,
              ),
            ),
            const Divider(height: 30, thickness: 1),
            Text(
              note.content ?? "No Content",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
