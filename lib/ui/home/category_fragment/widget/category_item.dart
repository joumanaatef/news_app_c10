import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news_application/model/category.dart';
import 'package:news_application/utils/app_colors.dart';

class CategoryItem extends StatelessWidget {
  Category category;
  int index;
  CategoryItem({super.key,required this.category,required this.index});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Stack(
      alignment: (index %2==0)?Alignment.bottomRight:Alignment.bottomLeft,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child:Image.asset(category.image),
        ),
        Padding(
          padding:  EdgeInsets.symmetric(horizontal: width*0.04,vertical: height*0.03),
          child: Container(
            width: width*0.40,
            height: height*0.07,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(84),
              color: AppColors.grayColor,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              textDirection:(index %2==0)? TextDirection.ltr: TextDirection.rtl ,
              children: [
                Padding(padding: EdgeInsets.symmetric(horizontal: width*0.02),
                  child:Text('View All',style:Theme.of(context).textTheme.labelLarge,) ,),
                CircleAvatar(
                  radius: 26,
                  backgroundColor:Theme.of(context).primaryColor,
                  child:(index %2==0)? Icon(Icons.arrow_forward_ios_outlined,color: Theme.of(context).indicatorColor,):
                  Icon(Icons.arrow_back_ios_outlined,color: Theme.of(context).indicatorColor,),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
