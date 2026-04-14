import 'package:flutter/material.dart';
import 'package:movieapp/core/Theme/ColorPalette.dart';
import 'package:movieapp/models/movies_model.dart';
class MovieCard extends StatelessWidget {
 final Movies movie;

  const MovieCard({super.key, required this.movie,});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme
        .of(context)
        .textTheme;
            return Center(
            child: Container(
              padding: EdgeInsets.all(6),
              height: 351,
              width: 234,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: NetworkImage(movie.mediumCoverImage!),
                  fit: BoxFit.fill,
                ),
              ),
              child: Align(
                alignment: Alignment.topLeft,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 2, horizontal: 3.5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color.fromARGB(150, 0, 0, 0),
                  ),
                  child: Row(
                    spacing: 2,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                       movie.rating!.toString(),
                        style: textTheme.titleMedium?.copyWith(
                          color: ColorPalette.textColor,
                        ),
                      ),
                      Icon(Icons.star, color: ColorPalette.yellow),
                    ],
                  ),
                ),
              ),
            ),
          );
  }
}
