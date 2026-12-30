import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../models/article.dart';
import '../services/news_service.dart';
import '../widgets/category_chips.dart';
import '../widgets/news_card.dart';

class NewsPage extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const NewsPage({super.key, required this.onToggleTheme});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  final NewsService _service = NewsService();
  int selectedIndex = 0;
  late Future<List<Article>> articles;

  @override
  void initState() {
    super.initState();
    articles = _service.fetchNews(categories[0]['value']!);
  }

  void selectCategory(int index) {
    setState(() {
      selectedIndex = index;
      articles = _service.fetchNews(categories[index]['value']!);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('News'),
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: Column(
        children: [
          CategoryChips(
            selectedIndex: selectedIndex,
            onSelected: selectCategory,
          ),
          Expanded(
            child: FutureBuilder<List<Article>>(
              future: articles,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                final list = snapshot.data!;
                if (list.isEmpty) {
                  return const Center(child: Text('No news found'));
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(12),
                  itemCount: list.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, i) => NewsCard(article: list[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}