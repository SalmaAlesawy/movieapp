part of 'register_cubit.dart';


sealed class RegisterState {}

final class RegisterInitial extends RegisterState {}
final class RegisterLoading extends RegisterState{}
final class RegisterSuccess extends RegisterState{
  String name;
  String email;
  String phone;
  String password;
  String image;
  RegisterSuccess({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.image
});
}
final class RegisterError extends RegisterState{
  String errorMessage;
  RegisterError({required this.errorMessage});
}
