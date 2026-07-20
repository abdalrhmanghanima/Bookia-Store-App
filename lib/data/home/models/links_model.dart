import 'package:bookia_store_app/domain/home/entities/links_entity.dart';

class LinksModel extends LinksEntity {
  const LinksModel({
    required super.first,
    required super.last,
    super.prev,
    super.next,
  });

  factory LinksModel.fromJson(Map<String, dynamic> json) {
    return LinksModel(
      first: json['first'] ?? '',
      last: json['last'] ?? '',
      prev: json['prev'],
      next: json['next'],
    );
  }
}