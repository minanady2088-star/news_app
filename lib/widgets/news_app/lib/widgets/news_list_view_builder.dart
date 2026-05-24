import 'package:flutter/material.dart';
import 'package:dio/dio.dart'; // تأكد من استدعاء حزمة Dio
import 'package:news_app/models/article_model.dart';
import 'package:news_app/widgets/news_list_view.dart';
import 'package:news_app/services/news_services.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class NewsListViewBuilder extends StatefulWidget {
  const NewsListViewBuilder({super.key, required this.category});

  final String category;
  @override
  State<NewsListViewBuilder> createState() => _NewsListViewBuilderState();
}

class _NewsListViewBuilderState extends State<NewsListViewBuilder> {
  // من الأفضل تحديد نوع المتغير لتجنب الأخطاء
  late Future<List<ArticleModel>> future;

  @override
  void initState() {
    super.initState();
    // هنا نقوم بتهيئة الـ future واستدعاء البيانات مرة واحدة فقط عند بناء الشاشة
    future = NewsServices(Dio()).getNews(category: widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SliverToBoxAdapter(
            child: Center(
              child: LoadingAnimationWidget.staggeredDotsWave(
                color: Colors.blue,
                size: 50,
              ),
            ),
          );
        }

        if (snapshot.hasError) {
          return const SliverToBoxAdapter(
            child: Center(child: Text('Oops, there was an error, try later')),
          );
        }

        return NewsListView(articles: snapshot.data!);
      },
    );
  }
}
