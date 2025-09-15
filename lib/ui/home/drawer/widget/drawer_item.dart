import 'package:flutter/material.dart';
import 'package:news_application/utils/app_colors.dart';

import '../../../../utils/app_assets.dart';
import '../../../../utils/app_styles.dart';

class DrawerItem extends StatelessWidget {
  String imagePath;
  String text;
 DrawerItem({super.key,required this.imagePath,required this.text});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return  Padding(
      padding: EdgeInsets.symmetric(
          horizontal: width*0.04,
          vertical: height*0.02
      ),
      child: Row(
        children: [
          Image.asset(imagePath),
          SizedBox(width: width*0.02,),
          Text(text,style: AppStyles.bold16White,),
        ],
      ),
    );
  }
}
