class MetaEntity {
  final int total;
  final int perPage;
  final int currentPage;
  final int lastPage;

  const MetaEntity({
    required this.total,
    required this.perPage,
    required this.currentPage,
    required this.lastPage,
  });
}