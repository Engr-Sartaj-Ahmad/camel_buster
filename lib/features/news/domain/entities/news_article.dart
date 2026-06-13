import 'package:equatable/equatable.dart';

class NewsArticle extends Equatable {
  final String title;
  final String? description;
  final String link;
  final DateTime? pubDate;
  final String? imageUrl;
  final String source;

  const NewsArticle({
    required this.title,
    this.description,
    required this.link,
    this.pubDate,
    this.imageUrl,
    required this.source,
  });

  @override
  List<Object?> get props => [title, link, pubDate];
}
