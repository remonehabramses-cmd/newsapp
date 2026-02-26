import 'package:flutter/cupertino.dart';
import 'package:newsapp/api/api_manager.dart';

import '../../model/SourceResponse.dart';

class  CategoryDetailsViewModel extends ChangeNotifier{
  //todo : hold data , handle logic
  List<Source>? sourcesList;//Source class in SourceResponse.dart
  String? errorMessage; //l message aly btygy men l
  // error ha5zenha 3shan ab2a a3redha
  //dh l error aly men na7yty w na7yt l server 
  void getSources(String categoryId)async{
    sourcesList=null;
    errorMessage=null;
    notifyListeners();
    try {
      var response = await ApiManager.getSources(categoryId);
      if (response!.status == 'error') {
        errorMessage = response.message!;
      } else {
        sourcesList = response.sources!;
      }
    } catch(e){
      errorMessage='Error load sources list';
    }
    notifyListeners();
  }



}