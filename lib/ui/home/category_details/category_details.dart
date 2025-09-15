import 'package:flutter/material.dart';
import 'package:news_application/api/api_manager.dart';
import 'package:news_application/model/category.dart';
import 'package:news_application/model/sourceResponse.dart';
import 'package:news_application/ui/home/category_details/source/source_tab_widget.dart';
import 'package:news_application/utils/app_colors.dart';

class CategoryDetails extends StatefulWidget {
  Category category;
   CategoryDetails({super.key,required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    return  FutureBuilder<SourceResponse?>(
        future: ApiManager.getSource(widget.category.id),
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
                      ApiManager.getSource(widget.category.id);
                      setState(() {

                      });
                    },
                    child: Text('try again',style: Theme.of(context).textTheme.labelMedium,))
              ],
            );
          }
          if(snapshot.data?.status=='error'){
            return Column(
              children: [
                Text(snapshot.data!.message!,style: Theme.of(context).textTheme.labelMedium,),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.grayColor
                  ),
                    onPressed: (){
                    ApiManager.getSource(widget.category.id);
                    setState(() {

                    });
                    },
                    child: Text('try again',style: Theme.of(context).textTheme.labelMedium,))
              ],
            );
          }
          var sourcesList=snapshot.data?.sources??[];
          return SourceTabWidget(sourcesList:sourcesList);
        },
    );
  }
}
