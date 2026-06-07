import '../../domain/entities/portfolio_project.dart';
import '../../domain/repositories/portfolio_repository.dart';

class PortfolioRepositoryImpl implements PortfolioRepository {
  @override
  Future<List<PortfolioProject>> getProjects() async {
    return [
      PortfolioProject(
        title: 'AI Portfolio Studio',
        description: 'A portfolio web app with smooth interactions and responsive layouts.',
        category: 'Web Design',
        tags: ['Flutter Web', 'Responsive', 'Clean Architecture'],
      ),
      PortfolioProject(
        title: 'Productivity Dashboard',
        description: 'A modern productivity dashboard with analytics cards and project tracking.',
        category: 'App UI',
        tags: ['Flutter', 'Dashboard', 'Material'],
      ),
      PortfolioProject(
        title: 'Mobile Showcase',
        description: 'A mobile-first presentation layer for showcasing client work and testimonials.',
        category: 'Mobile App',
        tags: ['Responsive', 'Animations', 'Adaptive UI'],
      ),
    ];
  }
}
