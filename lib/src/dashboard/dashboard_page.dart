import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:praposalapp/src/common/utils/theme.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Proposals"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.go('/'), // Go to templates to create new
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: GradientBackground(
        child: ListView.builder(
          padding: const EdgeInsets.all(24),
          itemCount: 5,
          itemBuilder: (context, index) {
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.description,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                title: Text(
                  "Proposal for Client ${index + 1}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  "Last edited: ${DateTime.now().subtract(Duration(days: index)).toString().split(' ')[0]}",
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Chip(
                      label: Text(
                        index % 2 == 0 ? "Draft" : "Sent",
                        style: TextStyle(
                          color: index % 2 == 0 ? Colors.orange : Colors.green,
                          fontSize: 12,
                        ),
                      ),
                      backgroundColor:
                          (index % 2 == 0 ? Colors.orange : Colors.green)
                              .withValues(alpha: 0.1),
                      side: BorderSide.none,
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.edit, size: 20),
                      onPressed: () => context.go('/editor/prop_$index'),
                    ),
                  ],
                ),
              ),
            ).animate().fadeIn(delay: (100 * index).ms).slideX();
          },
        ),
      ),
    );
  }
}
