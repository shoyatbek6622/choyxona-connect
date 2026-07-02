class Food {
  final String id;
  final String name;
  final String image;
  final String category;
  final int price;
  final bool available;

  const Food({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.price,
    required this.available,
  });
}