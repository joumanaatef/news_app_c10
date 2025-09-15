import 'package:flutter/material.dart';
import 'package:news_application/ui/home/drawer/widget/app_config_bottom_sheet.dart';
import 'package:news_application/ui/home/drawer/widget/drawer_item.dart';
import 'package:news_application/utils/app_assets.dart';
import 'package:news_application/utils/app_colors.dart';
import 'package:news_application/utils/app_styles.dart';
typedef OnDrawerItemClick=void Function();
class HomeDrawer extends StatelessWidget {
  VoidCallback onDrawerItemClick;
HomeDrawer({super.key,required this.onDrawerItemClick});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Container(
      color: AppColors.blackColor,
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            width: double.infinity,
      height:height*0.25,
      color:AppColors.whiteColor,
            child: Text('News App',style:AppStyles.bold24Black,),
          ),
        InkWell(
          onTap: (){
onDrawerItemClick();
          },
          child: DrawerItem(imagePath: AppAssets.iconHome, text:'Go To Home'),
        ),
          Divider(
            color: AppColors.whiteColor,
            thickness: 1,
            indent: width*0.04,
            endIndent:  width*0.04,
          ),
          DrawerItem(imagePath: AppAssets.iconThem, text:'Them'),
          AppConfigBottomSheet(text: 'Them'),
          SizedBox(height: height*0.02,),
          Divider(
            color: AppColors.whiteColor,
            thickness: 1,
            indent: width*0.04,
            endIndent:  width*0.04,
          ),
          DrawerItem(imagePath: AppAssets.iconLanguage, text:'Language'),
          AppConfigBottomSheet(text: 'Language'),
          SizedBox(height: height*0.02,),
        ],
      ),
    );
  }
}
