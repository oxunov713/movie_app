import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../common/constant/api_const.dart';
import '../../../common/constant/config.dart';
import '../../../common/model/movie_model.dart';
import '../../../common/style/app_colors.dart';
import '../../../common/style/app_icons.dart';
import '../../../common/util/custom_extension.dart';
import '../../../common/util/shimmer.dart';
import '../../detail/widget/movie_detail_screen.dart';
import '../data/popular_repository.dart';
import 'home_scope.dart';

class PopularMovieScreen extends StatefulWidget {
  const PopularMovieScreen({super.key});

  @override
  State<PopularMovieScreen> createState() => _PopularMovieScreenState();
}

class _PopularMovieScreenState extends State<PopularMovieScreen> {
  late final ScrollController controller;

  late final IPopularRepository repository;

  final List<MovieModel> movies = [];
  int page = 1;

  @override
  void initState() {
    super.initState();
    controller = ScrollController()..addListener(pagination);
    repository = const PopularRepository();
    getMovies();
  }

  void getMovies() async {
    movies.addAll(await repository.getMovies(page++));
    setState(() {});
  }

  void pagination() {
    if (controller.position.pixels == controller.position.maxScrollExtent) {
      getMovies();
    }
  }

  void openSearch() {
    final state = HomeScope.of(context);

    state.pageChange(1);
    state.focus.requestFocus();
  }

  @override
  void dispose() {
    controller
      ..removeListener(pagination)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.main,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: 50,
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  color: AppColors.searchBG,
                  borderRadius: BorderRadius.all(
                    Radius.circular(16),
                  ),
                ),
                child: ListTile(
                  title: Text(
                    'Search',
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: AppColors.textUnselected,
                    ),
                  ),
                  trailing: SvgPicture.asset(AppIcons.search),
                  onTap: openSearch,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(16),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Shimmer(
              linearGradient: shimmerGradient,
              child: Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    page = 1;
                    movies.clear();
                    getMovies();
                  },
                  child: GridView.builder(
                    controller: controller,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 1 / 1.4,
                    ),
                    itemCount: movies.length,
                    itemBuilder: (context, index) => InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MovieDetailScreen(movie: movies[index]),
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(16),
                        ),
                        child: CachedNetworkImage(
                          imageUrl: movies[index].posterPath != null
                              ? ApiConst.imageLoadEntry + movies[index].posterPath!
                              : Config.noImage,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => const ShimmerLoading(
                            size: Size.infinite,
                          ),
                          // progressIndicatorBuilder: (context, url, downloadProgress) => Center(
                          //   child: CircularProgressIndicator(value: downloadProgress.progress),
                          // ),
                          errorWidget: (context, url, error) => const Icon(Icons.error),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
