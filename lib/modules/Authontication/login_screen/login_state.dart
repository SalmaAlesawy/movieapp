part of 'login_cubit.dart';

sealed class LoginState {}

final class LoginInitial extends LoginState {}
final class LoginLoading extends LoginState{}
final class LoginSuccess extends LoginState{
  String emailAddress;
  String password;
  LoginSuccess({required this.emailAddress,required this.password});
}
final class LoginError extends LoginState{
  String errorMessage;
  LoginError({required this.errorMessage});
}
