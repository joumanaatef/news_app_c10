import 'package:flutter/material.dart';
import 'package:news_application/api/api_manager.dart';
import 'package:news_application/model/newsResponse.dart';
import 'package:news_application/ui/home/category_details/news/news_item.dart';

import '../../../../model/sourceResponse.dart';
import '../../../../utils/app_colors.dart';

class NewsWidget extends StatefulWidget {
  Source source;
  NewsWidget({required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    return FutureBuilder<NewsResponse?>(
        future: ApiManager.getNewsBySourceId(widget.source.id??''),
      builder: (context, snapshot) {
        if(snapshot.connectionState==ConnectionState.waiting){
          return Center(
            child: CircularProgressIndicator(
              color: AppColors.grayColor,
            ),
          );
        }
        else if(snapshot.hasError){
          return Column(
            children: [
              Text('something went wrong.',style: Theme.of(context).textTheme.labelMedium,),
              ElevatedButton(
                  onPressed: (){
                    ApiManager.getNewsBySourceId(widget.source.id??'');
                    setState(() {

                    });
                  },
                  child: Text('try again',style: Theme.of(context).textTheme.labelMedium,))
            ],
          );
        }
        var newsList=snapshot.data?.articles??[];
        return ListView.separated(
          separatorBuilder: (context, index) {
            return SizedBox(height: height*0.02,);
          },
            itemBuilder:(context, index) {
              return NewsItem(news: newsList[index],);
            },
        itemCount: newsList.length,
        );
      },
    );
  }
}
