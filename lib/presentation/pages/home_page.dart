import 'package:flutter/material.dart';
import '../../core/responsive_layout.dart';
import '../../data/repositories/portfolio_repository_impl.dart';
import '../../domain/entities/portfolio_project.dart';
import '../../domain/usecases/get_portfolio_items.dart';
import '../widgets/project_card.dart';
import '../widgets/section_header.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static final _repository = PortfolioRepositoryImpl();
  static final _getPortfolioItems = GetPortfolioItems(_repository);

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Portfolio'),
        centerTitle: false,
        actions: isMobile
            ? null
            : [
                TextButton(onPressed: () {}, child: const Text('Home', style: TextStyle(color: Colors.white))),
                TextButton(onPressed: () {}, child: const Text('Projects', style: TextStyle(color: Colors.white))),
                TextButton(onPressed: () {}, child: const Text('Contact', style: TextStyle(color: Colors.white))),
              ],
      ),
      drawer: isMobile
          ? Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  const DrawerHeader(child: Text('Portfolio', style: TextStyle(fontSize: 24, color: Colors.white)), decoration: BoxDecoration(color: Color(0xFF0E1D44)),),
                  ListTile(title: const Text('Home'), onTap: () => Navigator.of(context).pop()),
                  ListTile(title: const Text('Projects'), onTap: () => Navigator.of(context).pop()),
                  ListTile(title: const Text('Contact'), onTap: () => Navigator.of(context).pop()),
                ],
              ),
            )
          : null,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHero(context),
            const SizedBox(height: 28),
            _buildAbout(context),
            const SizedBox(height: 28),
            _buildSkills(context),
            const SizedBox(height: 28),
            _buildPortfolioSection(context),
            const SizedBox(height: 28),
            _buildContact(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    final isDesktop = ResponsiveLayout.isDesktop(context);
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Flex(
        direction: isDesktop ? Axis.horizontal : Axis.vertical,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'Hi, I’m Thai', subtitle: 'Creative Flutter designer & developer'),
                const SizedBox(height: 16),
                const Text(
                  'I build smooth, responsive portfolios and product experiences for web and mobile using Flutter and clean architecture.',
                  style: TextStyle(fontSize: 18, height: 1.5),
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    ElevatedButton(onPressed: () {}, child: const Text('View projects')),
                    OutlinedButton(onPressed: () {}, child: const Text('Contact me')),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 24, height: 24),
          Flexible(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20)],
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Featured work', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(height: 12),
                    Text('Modern portfolio design with responsive animations and a polished product detail page.'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAbout(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: 'About Me', subtitle: 'Design systems, app flows, and micro-interactions'),
        SizedBox(height: 12),
        Text(
          'I create high-quality Flutter experiences for web and mobile. My architecture keeps UI, business logic, and data separate so the app is easy to extend, test, and maintain.',
        ),
      ],
    );
  }

  Widget _buildSkills(BuildContext context) {
    final skills = ['Flutter', 'Dart', 'Responsive UI', 'Clean Architecture', 'Animations', 'Web & Mobile'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Skills', subtitle: 'What I bring to every project'),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: skills
              .map(
                (skill) => Chip(
                  label: Text(skill),
                  backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.12),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildPortfolioSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Projects', subtitle: 'Selected work and case studies'),
        const SizedBox(height: 16),
        FutureBuilder<List<PortfolioProject>>(
          future: _getPortfolioItems.call(),
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            final items = snapshot.data ?? [];
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: ResponsiveLayout.gridCount(context),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.05,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) => ProjectCard(project: items[index]),
            );
          },
        ),
      ],
    );
  }

  Widget _buildContact(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Let’s build something great together', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 12),
          const Text('Reach out for responsive web and mobile portfolio experiences built with Flutter.', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Theme.of(context).colorScheme.primary), child: const Text('Send a message')),
        ],
      ),
    );
  }
}
