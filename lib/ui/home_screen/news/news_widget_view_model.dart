import 'package:flutter/cupertino.dart';
import 'package:newsapp/api/api_manager.dart';
import '../../../model/NewsResponse.dart';

class NewsWidgetViewModel extends ChangeNotifier {
  List<News>? newsList;
  String? errorMessage;

  Future<void> getNewsBySourceId(String sourceId) async {
    // Reset values before making API request
    newsList = null;
    errorMessage = null;
    notifyListeners();

    try {
      var response = await ApiManager.getNewsBySourceId(sourceId);

      if (response.status == 'error') {
        errorMessage = response.message ?? 'Unknown error occurred';
      } else {
        newsList = response.articles;
      }
    } catch (e) {
      errorMessage = 'Error loading news list: $e';
    }

    notifyListeners();
  }
}
