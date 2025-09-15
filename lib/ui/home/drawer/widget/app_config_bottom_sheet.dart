import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_application/utils/app_colors.dart';
import 'package:news_application/utils/app_styles.dart';

class AppConfigBottomSheet extends StatelessWidget {
  String text;
 AppConfigBottomSheet({super.key,required this.text});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width*0.04),
      child: Container(
        padding:EdgeInsets.symmetric(horizontal: width*0.02) ,
       height: height*0.08,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.whiteColor,width: 2),

        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text,style: AppStyles.medium20White,),
            Icon(Icons.arrow_drop_down_outlined,color: AppColors.whiteColor,size: 35,)
          ],
        ),
      ),
    );
  }
}
