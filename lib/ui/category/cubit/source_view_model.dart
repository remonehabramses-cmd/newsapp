import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/api/api_manager.dart';
import 'package:newsapp/ui/category/cubit/sourec_states.dart';

import '../../../model/SourceResponse.dart';

class SourceViewModel extends Cubit<SourceState>{
  SourceViewModel():super(SourceInitialState()); //3shan a7el error el zero argument lma b3ml extends lel parent class .

  //todo : hold data / handla logic
  void getSources(String categoryId)async{
    try{
      emit(SourceLoadingState());//ba2olo 5ly balk al state loading
    var response = await ApiManager.getSources(categoryId);
    if(response?.status == 'error'){
      emit(SourceErrorState(errorMessage: response!.message!));
      return;
    }
    if(response!.status== 'ok'){
      emit(SourceSuccessState(sourceList: response.sources!));
    }
    }catch(e)
    {
      emit(SourceErrorState(errorMessage:e.toString()));
    }
  }


}