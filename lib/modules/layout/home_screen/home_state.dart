part of 'home_cubit.dart';

sealed class HomeStates {}

final class HomeInitialState extends HomeStates {}
final class LoadingHomePageState extends HomeStates{}
final class SuccessGetMoviesState extends HomeStates{
  MoviesModel movies;
  SuccessGetMoviesState({required this.movies});
}
final class ErrorGetMoviesState extends HomeStates{
  String errorMessage;
  ErrorGetMoviesState({required this.errorMessage});
}
