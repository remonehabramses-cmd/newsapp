import 'package:flutter/material.dart';
import 'package:newsapp/api/api_manager.dart';
import 'package:newsapp/model/NewsResponse.dart';
import 'package:newsapp/ui/home_screen/news/news_item.dart';
import 'package:newsapp/ui/home_screen/news/news_widget_view_model.dart';
import 'package:newsapp/utils/app_colors.dart';
import 'package:provider/provider.dart';

import '../../../model/SourceResponse.dart';

class NewsWidget extends StatefulWidget {
  final Source source;
  NewsWidget({required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  late NewsWidgetViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = NewsWidgetViewModel();

    // Ensures API call happens after first build phase
    Future.microtask(() {
      viewModel.getNewsBySourceId(widget.source.id ?? '');
    });
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<NewsWidgetViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.errorMessage != null) {
            return _buildErrorState(viewModel);
          } else if (viewModel.newsList == null) {
            return _buildLoadingState();
          } else {
            return _buildNewsList(viewModel);
          }
        },
      ),
    );
  }

  Widget _buildErrorState(NewsWidgetViewModel viewModel) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            viewModel.errorMessage!,
            style: Theme.of(context).textTheme.headlineLarge,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              viewModel.getNewsBySourceId(widget.source.id ?? '');
            },
            child: Text(
              'Try Again',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.greyColor,
      ),
    );
  }

  Widget _buildNewsList(NewsWidgetViewModel viewModel) {
    return ListView.builder(
      itemCount: viewModel.newsList!.length,
      itemBuilder: (context, index) {
        return NewsItem(news: viewModel.newsList![index]);
      },
    );
  }
}


// child: FutureBuilder<NewsResponse?>(
      //     future:ApiManager.getNewsBySourceId(widget.source.id ?? ""),
      //     builder: (context,snapshot){
      //       if(snapshot.connectionState == ConnectionState.waiting){
      //         return const Center(
      //             child: CircularProgressIndicator(
      //               color:AppColors.greyColor,
      //             )
      //         );
      //       }
      //       else if(snapshot.hasError){ //moshkela men 3nde ana
      //         return Center(
      //           child: Column(
      //             children: [
      //               Text("Something Went Wrong",
      //                 style: Theme.of(context).textTheme.headlineLarge,),
      //               ElevatedButton(onPressed: (){
      //                 ApiManager.getNewsBySourceId(widget.source.id??'');
      //                 setState(() {
      //
      //                 });
      //                 },
      //                   child: Text('Try Again',style: Theme.of(context).textTheme.headlineMedium,))
      //             ],
      //           ),
      //         );
      //       }
      //       if(snapshot.data!.status == 'error'){
      //         return Center(
      //           child: Column(
      //             children: [
      //               Text(snapshot.data!.message!,
      //                 style: Theme.of(context).textTheme.headlineLarge,),
      //               ElevatedButton(onPressed: (){
      //                 ApiManager.getNewsBySourceId(widget.source.id??'');
      //                 setState(() {
      //
      //                 });
      //               },
      //                   child: Text('Try Again',style: Theme.of(context).textTheme.headlineMedium,))
      //             ],
      //           ),
      //         );
      //       }
      //       var newsList = snapshot.data?.articles??[];
      //       return ListView.builder(
      //           itemBuilder:(context,index){
      //             return NewsItem(news:newsList[index],);
      //           },
      //       itemCount:newsList.length ,);
      //
      //     }),
