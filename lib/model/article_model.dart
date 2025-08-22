import 'dart:convert';

class Article {
  final String title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? content;

  Article({
    required this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.content,
  });

  // YENİ EKLENDİ: Article nesnesini, kaydedilebilir bir Map (sözlük) formatına çevirir.
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': urlToImage,
      'content': content,
    };
  }

  // YENİ EKLENDİ: Map'i, JSON metnine çevirir. (Serialize)
  String toJson() => json.encode(toMap());

  // YENİ EKLENDİ: Kaydedilmiş bir Map'ten (sözlükten) tekrar Article nesnesi oluşturur.
  factory Article.fromMap(Map<String, dynamic> map) {
    return Article(
      title: map['title'] ?? 'Başlık Yok',
      description: map['description'],
      url: map['url'],
      urlToImage: map['urlToImage'],
      content: map['content'],
    );
  }

  // YENİ EKLENDİ: JSON metninden tekrar Article nesnesi oluşturur. (Deserialize)
  factory Article.fromJson(String source) =>
      Article.fromMap(json.decode(source));
}
