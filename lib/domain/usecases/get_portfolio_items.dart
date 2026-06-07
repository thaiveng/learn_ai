import '../entities/portfolio_project.dart';
import '../repositories/portfolio_repository.dart';

class GetPortfolioItems {
  final PortfolioRepository repository;

  GetPortfolioItems(this.repository);

  Future<List<PortfolioProject>> call() {
    return repository.getProjects();
  }
}
