class TeaHouse {
  final String id;
  final String name;
  final String city;
  final String image;
  final String address;
  final String phone;
  final String workTime;
  final String description;
  final double rating;
  final bool isFavorite;

  const TeaHouse({
    required this.id,
    required this.name,
    required this.city,
    required this.image,
    required this.address,
    required this.phone,
    required this.workTime,
    required this.description,
    required this.rating,
    this.isFavorite = false,
  });

  TeaHouse copyWith({
    bool? isFavorite,
  }) {
    return TeaHouse(
      id: id,
      name: name,
      city: city,
      image: image,
      address: address,
      phone: phone,
      workTime: workTime,
      description: description,
      rating: rating,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}