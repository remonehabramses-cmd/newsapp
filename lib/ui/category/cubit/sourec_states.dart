import '../../../model/SourceResponse.dart';

abstract class SourceState{} //parent class (pointer men al parebt 3ndo pointer lel child class)"polymerphism"

class SourceInitialState extends SourceState{} //3shan al super 3aiz initiial state

class SourceLoadingState extends SourceState{}

class SourceErrorState extends SourceState{
  String errorMessage;
  SourceErrorState({required this.errorMessage});
}

class SourceSuccessState extends SourceState{
  List <Source> sourceList;
  SourceSuccessState({required this.sourceList});
}

