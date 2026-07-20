import 'package:bookia_store_app/domain/home/entities/meta_entity.dart';

class MetaModel extends MetaEntity {
  const MetaModel({
    required super.total,
    required super.perPage,
    required super.currentPage,
    required super.lastPage,
  });

  factory MetaModel.fromJson(Map<String, dynamic> json) {
    return MetaModel(
      total: json['total'] ?? 0,
      perPage: json['per_page'] ?? 0,
      currentPage: json['current_page'] ?? 0,
      lastPage: json['last_page'] ?? 0,
    );
  }
}