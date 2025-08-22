import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:newberapp/providers/news_provider.dart';
import 'package:newberapp/screens/webview_page.dart';
import 'package:provider/provider.dart';

class NewsList extends StatefulWidget {
  final String category;
  const NewsList({super.key, required this.category});

  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<NewsProvider>(
        context,
        listen: false,
      ).fetchNews(widget.category),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<NewsProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading(widget.category)) {
          return const Center(child: CircularProgressIndicator());
        }

        final articles = provider.articlesByCategory[widget.category] ?? [];

        return ListView.builder(
          itemCount: articles.length,
          itemBuilder: (context, index) {
            final article = articles[index];
            return InkWell(
              onTap: () {
                if (article.url != null) {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      // Gideceğin sayfa WebViewPage ve ona tüm haberi (article) gönder.
                      builder: (context) => WebViewPage(article: article),
                    ),
                  );
                }
              },
              child: Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (article.urlToImage != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: CachedNetworkImage(
                            imageUrl: article.urlToImage!,
                            placeholder: (context, url) => const Center(
                              child: CircularProgressIndicator(),
                            ),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.image_not_supported),
                          ),
                        ),
                      const SizedBox(height: 12),
                      Text(
                        article.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
