import '../repositories/product_repository.dart';

class SetProductLoadFailure {
  final ProductRepository repository;

  SetProductLoadFailure(this.repository);

  void call(bool shouldFail) {
    repository.setShouldFail(shouldFail);
  }
}
