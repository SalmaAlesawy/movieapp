import 'package:bloc/bloc.dart';
import 'package:movieapp/models/movies_model.dart';
import 'package:movieapp/network_handler/network_handler.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitialState());
  Future<void> getMovies() async {
    try {
      emit(LoadingHomePageState());
      var movies = await NetworkHandler.getAllMovies();
      emit(SuccessGetMoviesState(movies: movies));
    } catch (error) {
      emit(ErrorGetMoviesState(errorMessage: error.toString()));
    }
  }
}
