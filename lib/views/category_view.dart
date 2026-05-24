import 'package:flutter/material.dart';
import 'package:news_app/widgets/news_app/lib/widgets/news_list_view_builder.dart';

class CategoryView extends StatelessWidget {
  // تأكد من وجود "this.category" هنا داخل الأقواس
  const CategoryView({super.key, required this.category});

  final String category; // تأكد من تعريف هذا المتغير كـ String

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // نمرر الـ category للـ Builder ليعرف أي أخبار يجلب
          NewsListViewBuilder(category: category),
        ],
      ),
    );
  }
}
