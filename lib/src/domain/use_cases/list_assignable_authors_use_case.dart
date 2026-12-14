import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

class ListAssignableAuthorsUseCase {
  const ListAssignableAuthorsUseCase(this._repository);

  final AuthRepository _repository;

  Future<List<AssignableAuthor>> execute() {
    return _repository.listAssignableAuthors();
  }
}
