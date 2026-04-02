import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AddTaskModalWidget extends StatefulWidget {
  const AddTaskModalWidget({
    super.key,
    required this.onSubmit,
  });

  final Future<void> Function(String title, String subtitle) onSubmit;

  @override
  State<AddTaskModalWidget> createState() => _AddTaskModalWidgetState();
}

class _AddTaskModalWidgetState extends State<AddTaskModalWidget> {
  final _titleController = TextEditingController();
  final _subtitleController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _subtitleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedPadding(
      duration: const Duration(milliseconds: 150),
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add Task',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _titleController,
              textInputAction: TextInputAction.next,
              style: GoogleFonts.inter(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Title',
                labelStyle: GoogleFonts.inter(color: const Color(0xFFD4E2F5)),
                filled: true,
                fillColor: const Color(0xFF134FAF),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _subtitleController,
              style: GoogleFonts.inter(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Subtitle (optional)',
                labelStyle: GoogleFonts.inter(color: const Color(0xFFD4E2F5)),
                filled: true,
                fillColor: const Color(0xFF134FAF),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E69D2),
                  foregroundColor: Colors.white,
                ),
                onPressed: () async {
                  final title = _titleController.text.trim();
                  if (title.isEmpty) return;
                  await widget.onSubmit(title, _subtitleController.text.trim());
                  if (!mounted) return;
                  Navigator.of(context).pop();
                },
                child: Text(
                  'Add Task',
                  style: GoogleFonts.inter(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}