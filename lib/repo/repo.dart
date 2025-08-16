import 'package:news_c15_str/models/NewsDataResponse.dart';
import 'package:news_c15_str/models/sources_reponse.dart';

abstract class NewsRepo {
  Future<SourcesResponse> getSources(String catId);

  Future<NewsDataResponse> getEverything(String sourceId);
}


