import 'package:ofoq/features/authentication/domain/repositories/auth_repository.dart';

class DeleteAccountUseCase {
  final AuthRepository repository;

  DeleteAccountUseCase(this.repository);

  Future<void> execute() async {
    await repository.deleteAccount();
  }
}
