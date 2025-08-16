import 'package:news_c15_str/models/NewsDataResponse.dart';
import 'package:news_c15_str/models/sources_reponse.dart';

class NewsStates {
  RequestState? sourcesRequestState;
  RequestState? newsRequestState;
  SourcesResponse? sourcesResponse;
  NewsDataResponse? newsDataResponse;
  int? selectedIndex;

  NewsStates({
    this.sourcesResponse,
    this.newsRequestState,
    this.sourcesRequestState,
    this.newsDataResponse,
    this.selectedIndex,
  });

  NewsStates copyWith({
    RequestState? sourcesRequestState,
    RequestState? newsRequestState,
    SourcesResponse? sourcesResponse,
    NewsDataResponse? newsDataResponse,
    int? selectedIndex,
  }) {
    return NewsStates(
      sourcesRequestState: sourcesRequestState ?? this.sourcesRequestState,
      newsRequestState: newsRequestState ?? this.newsRequestState,
      sourcesResponse: sourcesResponse ?? this.sourcesResponse,
      newsDataResponse: newsDataResponse ?? this.newsDataResponse,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
}

class NewsInitState extends NewsStates {
  NewsInitState()
    : super(
        sourcesRequestState: RequestState.init,
        newsRequestState: RequestState.init,
        selectedIndex: 0,
      );
}

enum RequestState { init, loading, success, error }

// class NewsInitState extends NewsStates {}
//
// class GetSourcesLoadingState extends NewsStates {}
//
// class GetSourcesSuccessState extends NewsStates {
//   SourcesResponse response;
//
//   GetSourcesSuccessState(this.response);
// }
//
// class GetSourcesErrorState extends NewsStates {}
//
// class GetArticlesLoadingState extends NewsStates {}
//
// class GetArticlesSuccessState extends NewsStates {}
//
// class GetArticlesErrorState extends NewsStates {}
//
// class SelectedTabChanged extends NewsStates {}
