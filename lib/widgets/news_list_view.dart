import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'news_tile.dart';

class NewsListView extends StatelessWidget {
  final List<ArticleModel> articles;

  // هنا نستقبل القائمة جاهزة من الـ FutureBuilder
  const NewsListView({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    // استخدمنا SliverList لأنها المناسبة داخل CustomScrollView
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 22),
            child: NewsTile(articleModel: articles[index]),
          );
        },
        childCount: articles.length, // عدد الأخبار
      ),
    );
  }
}
