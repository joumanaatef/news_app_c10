import 'package:flutter/material.dart';
import 'package:news_application/ui/home/category_fragment/category_fragment.dart';
import 'package:news_application/ui/home/home_screen.dart';
import 'package:news_application/ui/home/search/search_screen.dart';
import 'package:news_application/utils/app_routes.dart';
import 'package:news_application/utils/app_theme.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute:AppRoutes.homeRoutesName,
      routes:{
        AppRoutes.homeRoutesName:(context)=>HomeScreen(),
        AppRoutes.searchRoutesName:(context)=>SearchScreen(),
      } ,
      theme:AppTheme.lightTheme ,
      darkTheme:AppTheme.darkTheme,
      themeMode:ThemeMode.light,
    );
  }
}
