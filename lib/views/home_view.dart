import 'package:flutter/material.dart';
import 'package:news_app/widgets/categories_list_view.dart';
import 'package:news_app/widgets/news_list_view_builder.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          title: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("News", style: TextStyle(color: Colors.black)),
              Text("Cloud", style: TextStyle(color: Colors.orange)),
            ],
          ),
        ),
        body: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: SizedBox(height: 100, child: CategoriesListView()),
            ),
            NewsListViewBuilder(category: "general"),

            // const SliverToBoxAdapter(child: NewsListView())),
          ],
        ), //Column(children: [CategoriesListView(),Expanded(child: NewsListView())],)
      ),
    );
  }
}
