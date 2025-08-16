import 'package:hive_flutter/hive_flutter.dart';
import 'package:news_c15_str/models/NewsDataResponse.dart';
import 'package:news_c15_str/models/sources_reponse.dart';

class CacheHelper {
  static const String sourceBox = "SourcesBox";
  static const String newsBox = "NewsBox";

  static Future<Box<SourcesResponse>> _openBox() async {
    if (!Hive.isBoxOpen(sourceBox)) {
      return Hive.openBox<SourcesResponse>(sourceBox);
    }

    return Hive.box<SourcesResponse>(sourceBox);
  }

  static Future<void> saveSourceResponse(SourcesResponse response) async {
    var box = await _openBox();
    await box.put("sourcesResponse", response);
  }

  static Future<SourcesResponse> getSourceResponse() async {
    var box = await _openBox();
    SourcesResponse? sourcesResponse = box.get("sourcesResponse");
    return sourcesResponse ?? SourcesResponse();
  }

  static Future<void> deleteSourceResponse() async {
    var box = await _openBox();

    box.delete("sourcesResponse");
  }


  ///////////////////////



  static Future<Box<NewsDataResponse>> _openNewsBox() async {
    if (!Hive.isBoxOpen(newsBox)) {
      return Hive.openBox<NewsDataResponse>(newsBox);
    }

    return Hive.box<NewsDataResponse>(newsBox);
  }

  static Future<void> saveNewsResponse(NewsDataResponse response,String sourceId) async {
    var box = await _openNewsBox();
    await box.put(sourceId, response);
  }

  static Future<NewsDataResponse> getNewsResponse(String sourceId) async {
    var box = await _openNewsBox();
    NewsDataResponse? newsDataResponse = box.get(sourceId);
    return newsDataResponse ?? NewsDataResponse();
  }

  static Future<void> deleteNewsResponse(String sourceId) async {
    var box = await _openNewsBox();

    box.delete(sourceId);
  }
}
