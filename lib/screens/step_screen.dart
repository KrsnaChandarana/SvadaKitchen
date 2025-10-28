import 'package:flutter/material.dart';
import '../models/recipe_model.dart';

class StepScreen extends StatefulWidget {
  final Recipe recipe;
  const StepScreen({super.key, required this.recipe});

  @override
  State<StepScreen> createState() => _StepScreenState();
}

class _StepScreenState extends State<StepScreen> {
  int index = 0;

  void _next() {
    if (index < widget.recipe.instructions.length - 1) {
      setState(() => index++);
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final steps = widget.recipe.instructions;
    final step = steps[index];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E1),
      appBar: AppBar(
        title: const Text(
          'Cooking Steps',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF4E342E),
          ),
        ),
        backgroundColor: const Color(0xFFFFCC80),
        elevation: 2,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFF4E342E)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // 🔹 Step Progress
            Column(
              children: [
                Text(
                  'Step ${index + 1} of ${steps.length}',
                  style: const TextStyle(
                    fontSize: 20,
                    color: Color(0xFF6D4C41),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: (index + 1) / steps.length,
                  color: const Color(0xFFF57C00),
                  backgroundColor: Colors.brown.withOpacity(0.2),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(10),
                ),
              ],
            ),

            // 🔹 Animated Step Text
            Expanded(
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 600),
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    final offsetAnimation = Tween<Offset>(
                      begin: const Offset(0.0, 0.3), // slide from bottom
                      end: Offset.zero,
                    ).animate(animation);
                    return SlideTransition(
                      position: offsetAnimation,
                      child: FadeTransition(opacity: animation, child: child),
                    );
                  },
                  child: Text(
                    step,
                    key: ValueKey<int>(index), // important for AnimatedSwitcher
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      color: Color(0xFF3E2723),
                      fontWeight: FontWeight.w500,
                      height: 1.6,
                    ),
                  ),
                ),
              ),
            ),

            // 🔹 Next Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _next,
                icon: Icon(
                  index < steps.length - 1 ? Icons.navigate_next : Icons.check_circle,
                  color: Colors.white,
                ),
                label: Text(
                  index < steps.length - 1 ? 'Next Step' : 'Finish',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF9800), // bright saffron/orange
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 6,
                ),
              ),
            ),


            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
