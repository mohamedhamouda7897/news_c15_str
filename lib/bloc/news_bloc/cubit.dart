import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_c15_str/bloc/news_bloc/states.dart';
import 'package:news_c15_str/core/api_manager.dart';
import 'package:news_c15_str/core/cache_helper.dart';
import 'package:news_c15_str/core/endPoints.dart';
import 'package:news_c15_str/models/NewsDataResponse.dart';
import 'package:news_c15_str/models/sources_reponse.dart';
import 'package:news_c15_str/repo/repo.dart';

class NewsCubit extends Cubit<NewsStates> {
  NewsRepo newsRepo;
  NewsCubit(this.newsRepo) : super(NewsInitState());



  Future<void> getSources(String catId) async {
    emit(state.copyWith(sourcesRequestState: RequestState.loading));
    try {


     var result=await newsRepo.getSources(catId);

      emit(
        state.copyWith(
          sourcesRequestState: RequestState.success,
          sourcesResponse: result,
        ),
      );


      getEveryThing(
        result.sources?[state.selectedIndex ?? 0].id ?? "",
      );
    } catch (e) {
      emit(state.copyWith(sourcesRequestState: RequestState.error));
    }
  }

  Future<void> getEveryThing(String sourceId) async {
    emit(
      state.copyWith(
        newsRequestState: RequestState.loading,
        sourcesRequestState: RequestState.init,
      ),
    );
    try {

      var result=await newsRepo.getEverything(sourceId);
      emit(
        state.copyWith(
          newsRequestState: RequestState.success,
          newsDataResponse: result,
        ),
      );
    } catch (e) {
      emit(state.copyWith(newsRequestState: RequestState.error));
    }
  }

  onSourceChange(int index) {
    emit(state.copyWith(selectedIndex: index));
    getEveryThing(state.sourcesResponse?.sources?[index].id ?? "");
  }
}
