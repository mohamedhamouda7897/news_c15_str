import 'package:news_c15_str/core/api_manager.dart';
import 'package:news_c15_str/core/cache_helper.dart';
import 'package:news_c15_str/models/NewsDataResponse.dart';
import 'package:news_c15_str/models/sources_reponse.dart';
import 'package:news_c15_str/repo/repo.dart';

import '../core/endPoints.dart';

class RemoteRepoImpl implements NewsRepo {
  ApiManager apiManager = ApiManager();

  @override
  Future<NewsDataResponse> getEverything(String sourceId) async {
    var response = await apiManager.getApi(
      EndPoints.everything,
      params: {"sources": sourceId},
    );

    NewsDataResponse newsDataResponse = NewsDataResponse.fromJson(
      response.data,
    );
    CacheHelper.saveNewsResponse(newsDataResponse,sourceId);
    return newsDataResponse;
  }

  @override
  Future<SourcesResponse> getSources(String catId) async {
    var response = await apiManager.getApi(
      EndPoints.sources,
      params: {"category": catId},
    );

    SourcesResponse sourcesResponse = SourcesResponse.fromJson(response.data);


    return sourcesResponse;
  }
}

class LocalRepoImpl implements NewsRepo {
  @override
  Future<NewsDataResponse> getEverything(String sourceId) {
    var response = CacheHelper.getNewsResponse(sourceId);
    return response;
  }

  @override
  Future<SourcesResponse> getSources(String catId) {
    var response = CacheHelper.getSourceResponse();
    return response;
  }
}
