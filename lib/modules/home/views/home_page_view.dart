import 'package:flutter/material.dart';

import '../../../common/theme/app_geometry.dart';
import '../../../common/widgets/custom_sized_boxes.dart';
import '../../page_not_found/views/page_not_found_view.dart';
import '../../users/views/user_search_page.dart';
import '../widgets/custom_drawer.dart';

class HomePageView extends StatelessWidget {
  static const String path = '/home';
  static const String name = 'home';

  const HomePageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SMMS Admin")),
      drawer: const CustomDrawer(),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            SBH10(),
            Padding(
              padding: AppEdgeInsets.h10,
              child: TabBar(
                tabs: [
                  Tab(text: "Users"),
                  Tab(text: "Census"),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [UserSearchPage(), PageNotFoundView()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
