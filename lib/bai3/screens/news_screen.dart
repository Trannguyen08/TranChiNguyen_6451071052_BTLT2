import 'package:flutter/material.dart';
import '../widgets/news_card.dart';
import '../utils/news_constants.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2196F3),
        title: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppConstants.appBarTitle,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Trần Chí Nguyên - 6451071052',
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          children: AppConstants.articles
              .map((article) => NewsCard(article: article))
              .toList(),
        ),
      ),
    );
  }
}

