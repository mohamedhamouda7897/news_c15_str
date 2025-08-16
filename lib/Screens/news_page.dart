import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:news_c15_str/Screens/widgets/news_item.dart';
import 'package:news_c15_str/bloc/news_bloc/cubit.dart';
import 'package:news_c15_str/bloc/news_bloc/states.dart';
import 'package:news_c15_str/core/api_manager.dart';
import 'package:news_c15_str/models/category_model.dart';
import 'package:news_c15_str/repo/repo_impl.dart';

class NewsPage extends StatelessWidget {
  String catId;
  NewsPage({super.key,required this.catId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          NewsCubit(false ? RemoteRepoImpl() : LocalRepoImpl())..getSources(catId),
      child: BlocConsumer<NewsCubit, NewsStates>(
        listener: (context, state) {
          if (state.newsRequestState == RequestState.loading ||
              state.sourcesRequestState == RequestState.loading) {
            context.loaderOverlay.show();
          } else {
            context.loaderOverlay.hide();
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              DefaultTabController(
                length: state.sourcesResponse?.sources?.length ?? 0,
                initialIndex: state.selectedIndex ?? 0,
                child: TabBar(
                  onTap: (value) {
                    BlocProvider.of<NewsCubit>(context).onSourceChange(value);
                  },
                  isScrollable: true,
                  indicatorPadding: EdgeInsets.zero,
                  tabAlignment: TabAlignment.start,
                  padding: EdgeInsets.zero,
                  labelColor: Colors.black,
                  indicatorColor: Colors.black,
                  dividerColor: Colors.transparent,
                  tabs:
                      state.sourcesResponse?.sources
                          ?.map((e) => Tab(text: e.name))
                          .toList() ??
                      [],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      return NewsItem(
                        article: state.newsDataResponse!.articles![index],
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(height: 12),
                    itemCount: state.newsDataResponse?.articles?.length ?? 0,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
