import 'package:bloc/bloc.dart';
import 'package:movieapp/core/utils/firebaseAuth.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  Future<void> signIn(String emailAddress, String password) async {
    try {
      emit(LoginLoading());
      await FireBaseAuthUtils.signIn(emailAddress, password);
      emit(LoginSuccess(password: password, emailAddress: emailAddress));
    } catch (error) {
      emit(LoginError(errorMessage: error.toString()));
    }
  }
}
