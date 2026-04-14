import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:movieapp/core/utils/firebaseAuth.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitial());
  Future<void> signUp(String emailAddress,String password,String phone,String name,String image)async{
    try{
      emit(RegisterLoading());
      await FireBaseAuthUtils.signUp(emailAddress, password);
      emit(RegisterSuccess(email: emailAddress,phone: phone,password: password,name: name,image: image));
    }catch(error){
      emit(RegisterError(
        errorMessage: error.toString()
      ));
    }
  }
}
