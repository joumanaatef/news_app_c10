import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_application/model/newsResponse.dart';
import 'package:news_application/utils/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';
class NewsItem extends StatelessWidget {
  News news;
NewsItem({super.key,required this.news});

  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    return
      InkWell(
        onTap:(){
          showNewsDetails(news,context);
        },
        child:
        Container(
        margin: EdgeInsets.symmetric(horizontal: width*0.02
        ),
        padding: EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.02),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Theme.of(context).indicatorColor,
            width: 1
          )
        ),
        child:Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: news.urlToImage??'',
                placeholder: (context, url) => Center(child:
                CircularProgressIndicator(backgroundColor:AppColors.grayColor ,)),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            SizedBox(height: height*0.02,),
            Text(news.title??'',style: Theme.of(context).textTheme.labelLarge,),
            SizedBox(height: height*0.02,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text('By:${news.author??''}',style: Theme.of(context).textTheme.labelSmall,)),
                Text(news.publishedAt??'',style: Theme.of(context).textTheme.labelSmall,)
              ],
            )
          ],
        ) ,
            ),
      );
  }

  void showNewsDetails(News news, BuildContext context) {
    showModalBottomSheet(
      context: context,
        builder: (context) =>
           Stack(
              children: [
                Container(
                  margin:const  EdgeInsets.symmetric(vertical: 8),
                  padding:const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: Theme.of(context).primaryColor,
                      width: 1
                  )
                          ),
                          child:Column(
                            crossAxisAlignment:CrossAxisAlignment.stretch,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CachedNetworkImage(
                      imageUrl: news.urlToImage??'',
                      placeholder: (context, url) => Center(child:
                      CircularProgressIndicator(backgroundColor:AppColors.grayColor ,)),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    ),
                  ),
                           Expanded(child:Text(news.description??'',style: Theme.of(context).textTheme.labelLarge,),),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FilledButton(onPressed: (){
                         launchUrl(mode:LaunchMode.inAppWebView,Uri.parse(news.url??''), );
                    },
                        style:FilledButton.styleFrom(
                          backgroundColor:Theme.of(context).indicatorColor,
                          padding:const EdgeInsets.all(18),
                          shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))
                        ),
                        child:Text('view full artical'),
                    ),
                  )
                ],
                          ) ,
                        ),
              ],
            ),
    );
  }
}
