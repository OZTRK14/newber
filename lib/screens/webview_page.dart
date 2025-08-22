import 'package:flutter/material.dart';
import 'package:newberapp/model/article_model.dart';
import 'package:newberapp/providers/favorites_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart'; // Yeni import
import 'package:webview_flutter/webview_flutter.dart';

class WebViewPage extends StatefulWidget {
  final Article article;
  const WebViewPage({super.key, required this.article});

  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..loadRequest(Uri.parse(widget.article.url!));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.article.title),
        actions: [
          // YENİ PAYLAŞ BUTONU
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              if (widget.article.url != null) {
                Share.share(
                  'Şu habere bir göz at: ${widget.article.url!}',
                  subject: widget.article.title,
                );
              }
            },
          ),
          // FAVORİ BUTONU
          Consumer<FavoritesProvider>(
            builder: (context, favoritesProvider, child) {
              final isFavorited = favoritesProvider.isFavorite(widget.article);
              return IconButton(
                icon: Icon(
                  isFavorited ? Icons.star : Icons.star_border,
                  color: isFavorited ? Colors.amber : null,
                ),
                onPressed: () {
                  if (isFavorited) {
                    favoritesProvider.removeFavorite(widget.article);
                  } else {
                    favoritesProvider.addFavorite(widget.article);
                  }
                },
              );
            },
          ),
        ],
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
