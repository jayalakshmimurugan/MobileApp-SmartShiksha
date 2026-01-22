import 'package:flutter/material.dart';

class NeedsScreen extends StatelessWidget {
  const NeedsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDE7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFEBEE),
        elevation: 0,
        title: const Text(
          "Teaching Materials",
          style: TextStyle(
            color: Color(0xFFD32F2F),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _categoryTitle("📘 Classroom Management"),
          _pdfCard(context, "Attendance Toolkit", "attendance.pdf"),
          _pdfCard(context, "Student Discipline Guide", "discipline.pdf"),

          const SizedBox(height: 16),
          _categoryTitle("🔬 Subject Resources"),
          _pdfCard(context, "Science TLM (Hands-on)", "science_tlm.pdf"),
          _pdfCard(context, "Math Activity Worksheets", "math_activities.pdf"),
          _pdfCard(context, "Language Bridge Notes", "language_bridge.pdf"),

          const SizedBox(height: 16),
          _categoryTitle("🧠 Pedagogy & Training"),
          _pdfCard(
            context,
            "Inclusive Teaching Methods",
            "inclusive_teaching.pdf",
          ),
          _pdfCard(context, "Bloom’s Taxonomy Guide", "blooms_taxonomy.pdf"),

          const SizedBox(height: 16),
          _categoryTitle("📝 Assessment & Exams"),
          _pdfCard(
            context,
            "Question Paper Blueprint",
            "question_blueprint.pdf",
          ),
          _pdfCard(context, "Rubrics & Evaluation", "rubrics.pdf"),
        ],
      ),
    );
  }

  /// Category Title
  Widget _categoryTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xFFD32F2F),
        ),
      ),
    );
  }

  /// PDF Card with animation + actions
  Widget _pdfCard(BuildContext context, String title, String fileName) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        splashColor: Colors.amber.withOpacity(0.2),
        onTap: () => _showPdfOptions(context, title, fileName),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3E0),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.picture_as_pdf,
                  color: Color(0xFFD32F2F),
                  size: 28,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: Colors.black45,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// View / Download options dialog
  void _showPdfOptions(BuildContext context, String title, String fileName) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFFFFFDE7),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFFD32F2F),
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.visibility, color: Colors.red),
              title: const Text("View PDF"),
              onTap: () {
                Navigator.pop(context);
                _showSnack(context, "Opening PDF preview...");
              },
            ),
            ListTile(
              leading: const Icon(Icons.download, color: Colors.orange),
              title: const Text("Download PDF"),
              onTap: () {
                Navigator.pop(context);
                _showSnack(context, "Downloading $fileName...");
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showSnack(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text), backgroundColor: const Color(0xFFD32F2F)),
    );
  }
}
