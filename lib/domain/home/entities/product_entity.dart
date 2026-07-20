class ProductEntity {
  final int id;
  final String name;
  final String description;
  final double price;
  final int discount;
  final double priceAfterDiscount;
  final int stock;
  final bool bestSeller;
  final String image;
  final String category;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.discount,
    required this.priceAfterDiscount,
    required this.stock,
    required this.bestSeller,
    required this.image,
    required this.category,
  });
}