
import 'package:flutter/material.dart';
import 'package:news_application/ui/home/category_fragment/widget/category_item.dart';

import '../../../model/category.dart';
import '../drawer/home_drawer.dart';
typedef OnCategoryItemClick=void Function(Category category);
class CategoryFragment extends StatelessWidget {
  List<Category> categoriesList=[];
  OnCategoryItemClick onCategoryItemClick;
  CategoryFragment({super.key,required this.onCategoryItemClick});
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    categoriesList=Category.getCategoriesList(false);
    return  Padding(
      padding: EdgeInsets.symmetric(
          horizontal: width*0.03
      ),
      child: Column(
        children: [
          Text('Good Morning\nHere is Some News For You',
            style: Theme.of(context).textTheme.headlineLarge,),
          SizedBox(height: height*0.02,),
          Expanded(
            child:ListView.separated(
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: (){
                      onCategoryItemClick(categoriesList[index]);
                    },
                    child: CategoryItem(category: categoriesList[index],index: index,),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: height*0.02,);
                },
                itemCount:categoriesList.length

            ),
          )
        ],
      ),
    );
  }
}
