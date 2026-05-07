import 'package:course_widget/bloc_udemy/PROVIDER/providers/color_provider.dart';
import 'package:course_widget/bloc_udemy/PROVIDER/widgets/pages/color_page.dart';
import 'package:course_widget/bloc_udemy/PROVIDER/widgets/pages/counter_page.dart';
import 'package:course_widget/bloc_udemy/PROVIDER/widgets/pages/todo_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TabPage extends StatelessWidget {

  static List<Icon> icons = const [
    Icon(Icons.numbers),
    Icon(Icons.palette),
    Icon(Icons.list),
  ];

  List<Tab> tabs = icons.map((icon) => Tab(icon: icon)).toList();
  TabBar tabBar() => TabBar(tabs: tabs, indicatorColor: Colors.white, unselectedLabelColor: Colors.black45, labelColor: Colors.black,);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: icons.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: context.watch<ColorProvider>().color,
          title: Text("Apprendre les providers"),
          bottom: tabBar(),
        ),
        body: TabBarView(
          children: [
          CounterPage(),
          ColorPage(),
          TodoPage(),

        ]),
      ),
    );
  }
}
