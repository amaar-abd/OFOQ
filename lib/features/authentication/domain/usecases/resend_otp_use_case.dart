import 'package:ofoq/features/authentication/domain/repositories/auth_repository.dart';

class ResendOTPUseCase {
  final AuthRepository repository;

  const ResendOTPUseCase(this.repository);

  Future<void> call({required String email}) async {
    await repository.resendSignUpOTP(email: email);
  }
}
