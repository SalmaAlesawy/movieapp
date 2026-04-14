import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movieapp/core/gen/assets.gen.dart';
import 'package:movieapp/core/theme/ColorPalette.dart';
import 'package:movieapp/modules/layout/home_screen/home_cubit.dart';
import 'package:movieapp/widgets/CustomTextButton.dart';
import 'package:movieapp/widgets/movie_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return SafeArea(
      child: BlocProvider(
        create: (context) => HomeCubit()..getMovies(),
        child: Scaffold(
          body: SingleChildScrollView(
            child: Stack(
              children: [
                Assets.images.a1917SamMendes.image(),
                Assets.images.a1917SamMendes2.image(),
                Column(
                  children: [
                    Assets.images.availableNow.image(),
                    CarouselSlider.builder(
                      itemBuilder: (context, index, realIndex) {
                        return BlocBuilder<HomeCubit, HomeStates>(
                          builder: (context, states) {
                            switch (states) {
                              case HomeInitialState():
                                return Text("Initial");
                              case LoadingHomePageState():
                                return Center(
                                  child: CircularProgressIndicator(),
                                );
                              case SuccessGetMoviesState():
                                return MovieCard(
                                  movie: states.movies.data!.movies![index],
                                );
                              case ErrorGetMoviesState():
                                return Text(states.errorMessage);
                            }
                          },
                        );
                      },
                      itemCount: 5,
                      options: CarouselOptions(
                        height: 400,
                        viewportFraction: 0.55,
                        initialPage: 0,
                        enableInfiniteScroll: true,
                        reverse: true,
                        enlargeCenterPage: true,
                        enlargeFactor: 0.4,
                        scrollDirection: Axis.horizontal,
                      ),
                    ),
                    Assets.images.watchNow.image(),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Action", style: textTheme.titleLarge),
                        Row(
                          spacing: 0,
                          children: [
                            Customtextbutton(text: "See More"),
                            Icon(
                              Icons.arrow_forward,
                              color: ColorPalette.yellow,
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 200,
                      width: double.infinity,
                      child: ListView.separated(
                        shrinkWrap: false,
                        separatorBuilder: (context, index) {
                          return SizedBox(width: 15);
                        },
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return SizedBox(width: 146, child: BlocBuilder<HomeCubit, HomeStates>(
                            builder: (context, states) {
                              switch (states) {
                                case HomeInitialState():
                                  return Text("Initial");
                                case LoadingHomePageState():
                                  return Center(
                                    child: CircularProgressIndicator(),
                                  );
                                case SuccessGetMoviesState():
                                  return MovieCard(
                                    movie: states.movies.data!.movies![index],
                                  );
                                case ErrorGetMoviesState():
                                  return Text(states.errorMessage);
                              }
                            },
                          ));
                        },
                        itemCount: 5,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
