class LinksEntity {
  final String first;
  final String last;
  final String? prev;
  final String? next;

  const LinksEntity({
    required this.first,
    required this.last,
    this.prev,
    this.next,
  });
}