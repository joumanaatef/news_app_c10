import 'package:flutter/material.dart';
import 'package:news_application/model/newsResponse.dart';

import '../../../utils/app_assets.dart';

class SearchScreen extends StatefulWidget {

  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController=TextEditingController();
  List<News>news=[];
  int maxResults=0;
  int currentPage=1;
  String errorMsg='';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              leading:SizedBox.shrink(),
              leadingWidth: 0,
              floating: true,
              title: TextFormField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: 'search',
                  prefixIcon: Image.asset(AppAssets.iconSearchLight,color: Theme.of(context).indicatorColor),
                  suffixIcon: Icon(Icons.close,color:Theme.of(context).indicatorColor ,),
                  border:OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color:Theme.of(context).indicatorColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color:Theme.of(context).indicatorColor),
                  ),
                  disabledBorder:OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color:Theme.of(context).indicatorColor),
                  ) ,
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color:Theme.of(context).indicatorColor),
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
