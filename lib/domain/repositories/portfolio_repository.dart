import '../entities/portfolio_project.dart';

abstract class PortfolioRepository {
  Future<List<PortfolioProject>> getProjects();
}
