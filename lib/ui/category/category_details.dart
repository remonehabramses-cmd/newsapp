import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/api/api_manager.dart';
import 'package:newsapp/model/SourceResponse.dart';
import 'package:newsapp/model/category_model.dart';
import 'package:newsapp/ui/category/category_details_view_model.dart';
import 'package:newsapp/ui/category/cubit/source_view_model.dart';
import 'package:newsapp/ui/category/cubit/sourec_states.dart';
import 'package:newsapp/ui/category/source_tab_widget.dart';
import 'package:newsapp/utils/app_colors.dart';


class CategoryDetails extends StatefulWidget {
CategoryModel category;
CategoryDetails({required this.category});
  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  SourceViewModel viewModel =SourceViewModel();
  //CategoryDetailsViewModel viewModel=CategoryDetailsViewModel();

  @override
  void initState() {
    super.initState();
    viewModel.getSources(widget.category.id);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SourceViewModel,SourceState>(
      bloc: viewModel,
        builder: (context,state){
          if(state is SourceLoadingState){
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.greyColor,
              ),
            );

          }else if (state is SourceErrorState){

            return Center(
                          child: Column(
                            children: [
                              Text(state.errorMessage,
                                style: Theme.of(context).textTheme.headlineLarge,),
                              ElevatedButton(onPressed: (){
                              viewModel.getSources(widget.category.id);
                                },
                                  child: Text('Try Again',style: Theme.of(context).textTheme.headlineMedium,))
                                        ],
                                      ),
                                    );
          }else if (state is SourceSuccessState ){
            return SourceTabWidget(sourcesList: state.sourceList);

          }else{
            return Container();
          }

        }

    );





    //or
    //   ChangeNotifierProvider(
    //   create: (context)=>viewModel,
    //   child:Consumer<CategoryDetailsViewModel>(
    //       builder: (context,viewModel,child){
    //         if(viewModel.errorMessage != null){ //3ndy error
    //           return Center(
    //             child: Column(
    //               children: [
    //                 Text(viewModel.errorMessage!,
    //                   style: Theme.of(context).textTheme.headlineLarge,),
    //                 ElevatedButton(onPressed: (){
    //                   //ApiManager.getSources(widget.category.id);
    //                   viewModel.getSources(widget.category.id);
    //                   //setState(() {
    //                   //});
    //                   },
    //                     child: Text('Try Again',style: Theme.of(context).textTheme.headlineMedium,))
    //                           ],
    //                         ),
    //                       );
    //         }
    //         else if (viewModel.sourcesList == null){
    //            //loading
    //               return const Center(
    //                 child: CircularProgressIndicator(
    //                   color: Colors.grey
    //                 ),
    //               );
    //       }
    //       else{
    //         return SourceTabWidget(sourcesList: viewModel.sourcesList!);
    //
    //       }
    //
    //   }
    //   )
    // );
    //or
    //   FutureBuilder<SourceResponse?>(
    //       future:ApiManager.getSources(widget.category.id), //bnady 3l api aly hatrg3li l future
    //       builder: (context,snapshot){
    //         //loading
    //         if(snapshot.connectionState==ConnectionState.waiting){
    //           return Center(
    //             child: CircularProgressIndicator(
    //               color: Colors.grey
    //             ),
    //           );
    //         }
    //         else if (snapshot.hasError){ //fe error 7sl men na7yty
    //           return Column(
    //             children: [
    //               Text('Something went Wrong'),
    //               ElevatedButton(onPressed: (){
    //                 ApiManager.getSources(widget.category.id);
    //                 setState(() {
    //
    //                 });
    //               },
    //                   child:Text('Try Again')),
    //             ],
    //           );
    //         }
    //         //todo server response ( okay , error ) "status"
    //
    //         //todo : server response => error:
    //         if(snapshot.data!.status == 'error'){
    //           return Center(
    //             child: Column(
    //               children: [
    //                 Text("Something Went Wrong",
    //                   style: Theme.of(context).textTheme.headlineLarge,),
    //                 ElevatedButton(onPressed: (){
    //                   ApiManager.getSources(widget.category.id);
    //                   setState(() {
    //
    //                   });
    //                 },
    //                     child: Text('Try Again',style: Theme.of(context).textTheme.headlineMedium,))
    //               ],
    //             ),
    //           );
    //         }
    //         //todo server respone => successe
    //         var sourcesList = snapshot.data!.sources!; //list msader al akhbar fe 7alet l response success
    //         return SourceTabWidget(sourcesList: sourcesList);
    //
    //       }
    //   ),
    // );
  }
}
