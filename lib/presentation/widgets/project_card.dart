import 'package:flutter/material.dart';
import '../../domain/entities/portfolio_project.dart';

class ProjectCard extends StatelessWidget {
  final PortfolioProject project;

  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(project.category.toUpperCase(), style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(project.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Expanded(child: Text(project.description, style: const TextStyle(fontSize: 15, height: 1.5, color: Colors.black87))),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              children: project.tags
                  .map((tag) => Chip(
                        label: Text(tag),
                        backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.12),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
