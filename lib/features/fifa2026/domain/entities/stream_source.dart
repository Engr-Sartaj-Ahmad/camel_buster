import 'package:equatable/equatable.dart';

class StreamSource extends Equatable {
  final String id;
  final String name;
  final String url;
  final String type;
  final String quality;
  final String language;
  final bool isReliable;

  const StreamSource({
    required this.id,
    required this.name,
    required this.url,
    required this.type,
    this.quality = '720p',
    this.language = 'EN',
    this.isReliable = true,
  });

  @override
  List<Object?> get props => [id, name, url, type];
}
