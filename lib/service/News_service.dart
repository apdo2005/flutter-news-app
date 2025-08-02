import 'package:dio/dio.dart';
import 'package:news_application/models/Articles_model.dart';

class NewsService {
  final dio = Dio();
  Future<List<ArticlesModel>> getNews( {required String category}) async {
    
      var response = await dio.get(
          'https://gnews.io/api/v4/top-headlines?category=$category&apikey=fd70b8ace029c9e4775bf292724b9e59');
      Map<String, dynamic> jsondata = response.data;
      List<dynamic> articles = jsondata['articles'];
      List<ArticlesModel> articlelist = [];
      for (var article in articles) {
  ArticlesModel articlemodel =  ArticlesModel.fromjson(article);     
          articlelist.add(articlemodel); 
           print(article);
      } 
      return articlelist;
      
     
  }
}
