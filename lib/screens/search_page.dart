import 'package:flutter/material.dart';
import 'package:newberapp/providers/news_provider.dart';
import 'package:newberapp/screens/webview_page.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';

// Arama kutusundaki metni yönetmek için StatefulWidget'a çeviriyoruz.
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  // C#'taki bir TextBox kontrolü gibi, yazı kutusunu kontrol etmemizi sağlar.
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Provider'a daha kolay erişim için bir değişken oluşturuyoruz.
    final newsProvider = Provider.of<NewsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        // Başlık çubuğunun içine direkt olarak bir metin giriş alanı (TextField) yerleştiriyoruz.
        title: TextField(
          controller: _controller,
          decoration: const InputDecoration(
            hintText: 'Haber ara...',
            border: InputBorder.none,
          ),
          // Kullanıcı klavyeden 'ara' tuşuna bastığında bu fonksiyon çalışır.
          // C#'taki TextBox_KeyDown event'inde Enter tuşunu kontrol etmeye benzer.
          onSubmitted: (value) {
            if (value.isNotEmpty) {
              // Arama işlemini tetikliyoruz.
              newsProvider.search(value);
            }
          },
        ),
      ),
      body: Consumer<NewsProvider>(
        builder: (context, provider, child) {
          // Eğer arama yapılıyorsa, yükleme animasyonu göster.
          if (provider.isSearching) {
            return const Center(child: CircularProgressIndicator());
          }
          // Eğer hiç arama yapılmadıysa veya sonuç yoksa, bilgi mesajı göster.
          if (provider.searchResults.isEmpty) {
            return const Center(
              child: Text('Aramak istediğiniz kelimeyi yukarıya yazın.'),
            );
          }
          // Sonuçlar varsa, Favoriler sayfasında yaptığımız gibi listele.
          return ListView.builder(
            itemCount: provider.searchResults.length,
            itemBuilder: (context, index) {
              final article = provider.searchResults[index];
              return InkWell(
                onTap: () {
                  if (article.url != null) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => WebViewPage(article: article),
                      ),
                    );
                  }
                },
                child: Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 16,
                  ),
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
      ),
    );
  }
}
