import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../common/constant/api_const.dart';
import '../../common/constant/config.dart';
import '../../common/model/movie_model.dart';
import '../../common/style/app_colors.dart';
import '../../common/util/custom_extension.dart';
import '../../common/util/shimmer.dart';
import '../detail/widget/movie_detail_screen.dart';
import '../watch_list/widget/watch_list_screen.dart';

class MovieItem extends StatefulWidget {
  const MovieItem({
    required this.movie,
    super.key,
  });

  final MovieModel movie;

  @override
  State<MovieItem> createState() => _MovieItemState();
}

class _MovieItemState extends State<MovieItem> {
  bool loading = true;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailScreen(movie: widget.movie),
          ),
        );

        if (context.mounted) {
          WatchListScreen.maybeOf(context)?.state.getMovies();
        }
      },
      child: Shimmer(
        linearGradient: shimmerGradient,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5.0),
          child: SizedBox(
            height: 180,
            child: Row(
              children: [
                AspectRatio(
                  aspectRatio: 1 / 1.2,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(
                      Radius.circular(16),
                    ),
                    child: CachedNetworkImage(
                      imageUrl: widget.movie.posterPath != null
                          ? ApiConst.imageLoadEntry + widget.movie.posterPath!
                          : Config.noImage,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => const ShimmerLoading(size: Size.infinite),
                      // progressIndicatorBuilder: (context, url, downloadProgress) => Center(
                      //   child: CircularProgressIndicator(value: downloadProgress.progress),
                      // ),
                      errorWidget: (context, url, error) => const Icon(Icons.error),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.movie.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleLarge?.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                      MovieDetailWidget(
                        color: AppColors.yellow,
                        icon: CupertinoIcons.star,
                        text: widget.movie.voteAverage.toStringAsFixed(1),
                      ),
                      MovieDetailWidget(
                        icon: CupertinoIcons.heart,
                        text: widget.movie.voteCount.toString(),
                      ),
                      MovieDetailWidget(
                        icon: CupertinoIcons.calendar,
                        text: widget.movie.releaseDate.isNotEmpty
                            ? widget.movie.releaseDate.substring(0, 4)
                            : 'Not released',
                      ),
                      MovieDetailWidget(
                        icon: CupertinoIcons.globe,
                        text: widget.movie.originalLanguage,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MovieDetailWidget extends StatelessWidget {
  const MovieDetailWidget({
    this.color = AppColors.white,
    required this.text,
    required this.icon,
    super.key,
  });

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16,
            color: color,
          ),
          const SizedBox(width: 5),
          Text(
            text,
            style: context.textTheme.titleMedium?.copyWith(
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
