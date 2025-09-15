import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_application/api/api_constants.dart';
import 'package:news_application/api/end_points.dart';
import 'package:news_application/model/sourceResponse.dart';

import '../model/newsResponse.dart';
class ApiManager{
  //https://newsapi.org/v2/top-headlines/sources?apiKey=d96d924867b14b4fb528e355dbf8a303
static Future<SourceResponse?> getSource(String categoryId)async{
  Uri url=Uri.https(ApiConstants.baseUrl,EndPoints.sourceApi,
    {
      'apiKey':ApiConstants.apiKey,
      'category': categoryId

    }
  );
  try{
    var response =await http.get(url);
    var responseBody= response.body;     //to String
    var json=jsonDecode(responseBody);    //to json
    return SourceResponse.fromJson(json);
    //SourceResponse.fromJson(jsonDecode(response.body));
  }catch(e){
    throw e;
  }

}
static Future<NewsResponse?> getNewsBySourceId(String sourceId)async{
  Uri url=Uri.https(ApiConstants.baseUrl,EndPoints.newsApi,
      {
        'apiKey':ApiConstants.apiKey,
        'sources':sourceId
      }
  );
  try{
    var response =await http.get(url);
    var responseBody= response.body;     //to String
    var json=jsonDecode(responseBody);    //to json
    return NewsResponse.fromJson(json);
    //SourceResponse.fromJson(jsonDecode(response.body));
  }catch(e){
    throw e;
  }

}
}