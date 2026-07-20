import 'package:bookia_store_app/domain/home/entities/slider_entity.dart';

class SliderModel extends SliderEntity {
  const SliderModel({
    required super.image,
  });

  factory SliderModel.fromJson(Map<String, dynamic> json) {
    return SliderModel(
      image: json['image'] ?? '',
    );
  }
}