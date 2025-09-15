import 'package:flutter/material.dart';
import 'package:news_application/model/category.dart';
import 'package:news_application/ui/home/category_details/category_details.dart';
import 'package:news_application/ui/home/category_fragment/category_fragment.dart';
import 'package:news_application/utils/app_assets.dart';
import 'package:news_application/utils/app_routes.dart';
import 'drawer/home_drawer.dart';

class HomeScreen extends StatefulWidget {
 HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedCategory==null?
          'Home':selectedCategory!.title,style: Theme.of(context).textTheme.headlineLarge,),
        actions: [
          Padding(padding: EdgeInsets.symmetric(horizontal: width*0.04),
          child: InkWell(
            onTap: (){
              Navigator.pushNamed(context, AppRoutes.searchRoutesName);
            },
            child:Image.asset(AppAssets.iconSearchLight,color: Theme.of(context).indicatorColor,)
          ),
          ),
        ],
      ),
      drawer: Drawer(
       child:  HomeDrawer(onDrawerItemClick: onDrawerItemClick,)
      ),
      body:selectedCategory==null?
      CategoryFragment(onCategoryItemClick:onCategoryItemClick,):
          CategoryDetails(category: selectedCategory!,)
    );
  }
  Category? selectedCategory;
  void onCategoryItemClick(Category newSelectedCategory){
    selectedCategory=newSelectedCategory;
    setState(() {

    });
  }
  void onDrawerItemClick(){
    selectedCategory=null;
    Navigator.pop(context);
    setState(() {

    });
  }
}
