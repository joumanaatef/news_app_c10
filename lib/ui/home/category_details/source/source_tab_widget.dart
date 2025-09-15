import 'package:flutter/material.dart';
import 'package:news_application/model/sourceResponse.dart';
import 'package:news_application/ui/home/category_details/news/news_widget.dart';
import 'package:news_application/ui/home/category_details/source/source_name.dart';

import '../../../../model/newsResponse.dart';

class SourceTabWidget extends StatefulWidget {
List<Source> sourcesList;
SourceTabWidget({super.key, required this.sourcesList});
  @override
  State<SourceTabWidget> createState() => _SourceTabWidgetState();
}

class _SourceTabWidgetState extends State<SourceTabWidget> {
int selectedIndex=0;

  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    return DefaultTabController(
        length:widget.sourcesList.length ,
        child:Column(
          children: [
            TabBar(
              onTap: (index){
                selectedIndex=index;
                setState(() {

                });
              },
              isScrollable: true,
tabAlignment: TabAlignment.start,
                indicatorColor: Theme.of(context).indicatorColor,
                tabs: widget.sourcesList.map((sources) {
              return SourceName(sources:sources ,isSelected: selectedIndex==widget.sourcesList.indexOf(sources));
            },).toList()),
            SizedBox(height: height*0.02,),
Expanded(child: NewsWidget(source:widget.sourcesList[selectedIndex]))
          ],
        ),);
  }
}
