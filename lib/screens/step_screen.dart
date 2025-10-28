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
    return Scaffold(
      appBar: AppBar(title: const Text('Cooking Steps')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Step ${index + 1} of ${steps.length}', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Text(steps[index], style: Theme.of(context).textTheme.bodyLarge),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _next,
                child: Text(index < steps.length - 1 ? 'Next Step' : 'Finish'),
              ),
            )
          ],
        ),
      ),
    );
  }
}


