import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../census/views/census_search_page.dart';
import '../widgets/custom_drawer.dart';

class HomePageView extends ConsumerStatefulWidget {
  static const String path = '/home';
  static const String name = 'home';

  const HomePageView({super.key});

  @override
  ConsumerState<HomePageView> createState() => _HomePageViewState();
}

class _HomePageViewState extends ConsumerState<HomePageView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SMMS Admin")),
      drawer: const CustomDrawer(),
      body: CensusSearchPage(),
    );
  }
}
