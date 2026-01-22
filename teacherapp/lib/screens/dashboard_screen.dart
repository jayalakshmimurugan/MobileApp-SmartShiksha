import 'package:flutter/material.dart';
import 'needs_screen.dart';
import 'training_screen.dart';
import 'tools_screen.dart';
import 'feedback_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController opinionCtrl = TextEditingController();

  late AnimationController _controller;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  void submitOpinion() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFFFFFDE7),
        title: const Text(
          "Submitted",
          style: TextStyle(color: Color(0xFFD32F2F)),
        ),
        content: const Text("Your classroom concern has been recorded."),
        actions: [
          TextButton(
            onPressed: () {
              opinionCtrl.clear();
              Navigator.pop(context);
            },
            child: const Text("OK", style: TextStyle(color: Color(0xFFD32F2F))),
          ),
        ],
      ),
    );
  }

  Widget _sideNavIcon(IconData icon, String label, Widget page) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Column(
          children: [
            Icon(icon, size: 24, color: const Color(0xFFE53935)),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  Widget _progressCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }

  /// Student-themed animated illustration
  Widget _studentAnimation() {
    return SizedBox(
      height: 120,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: AnimatedContainer(
              duration: const Duration(seconds: 2),
              curve: Curves.easeInOut,
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://cdn-icons-png.flaticon.com/512/201/201818.png',
                  ),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(40),
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: AnimatedContainer(
              duration: const Duration(seconds: 2),
              curve: Curves.easeInOut,
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://cdn-icons-png.flaticon.com/512/1995/1995574.png',
                  ),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(50),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Bar graph with normalized height
  Widget _sampleGraph() {
    final bars = [0.4, 0.6, 0.8, 0.5, 0.7]; // values from 0 to 1

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Training Progress",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFFE53935),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(
              bars.length,
              (i) => Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  height: 140 * bars[i], // normalize to max 140px
                  decoration: BoxDecoration(
                    color: i % 2 == 0
                        ? Colors.amberAccent.shade100
                        : Colors.redAccent.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sideWidth = MediaQuery.of(context).size.width < 380 ? 60.0 : 72.0;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDE7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF3E0),
        elevation: 0,
        title: const Text(
          "Hello, Teacher 👋",
          style: TextStyle(
            color: Color(0xFFE53935),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: Row(
          children: [
            /// SIDE NAV BAR
            Container(
              width: sideWidth,
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _sideNavIcon(Icons.list_alt, "Needs", const NeedsScreen()),
                  _sideNavIcon(
                    Icons.school,
                    "Training",
                    const TrainingScreen(),
                  ),
                  _sideNavIcon(Icons.build, "Tools", const ToolsScreen()),
                  _sideNavIcon(
                    Icons.feedback,
                    "Feedback",
                    const FeedbackScreen(),
                  ),
                ],
              ),
            ),

            /// MAIN CONTENT
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _studentAnimation(),
                    const SizedBox(height: 18),

                    /// Opinion Box
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: const [
                          BoxShadow(color: Colors.black12, blurRadius: 10),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Classroom Challenge",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFE53935),
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: opinionCtrl,
                            maxLines: 3,
                            decoration: const InputDecoration(
                              hintText:
                                  "Describe the challenge you are facing...",
                              filled: true,
                              fillColor: Color(0xFFFFFDE7),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(14),
                                ),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerRight,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFE53935),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: submitOpinion,
                              child: const Text("Submit"),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 22),

                    /// Progress Cards
                    Row(
                      children: [
                        _progressCard(
                          "Trainings",
                          "6",
                          Icons.school,
                          Colors.orange,
                        ),
                        const SizedBox(width: 10),
                        _progressCard(
                          "Score",
                          "420",
                          Icons.star,
                          Colors.redAccent,
                        ),
                        const SizedBox(width: 10),
                        _progressCard(
                          "Rewards",
                          "3",
                          Icons.card_giftcard,
                          Colors.amber,
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    /// Graph
                    _sampleGraph(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
