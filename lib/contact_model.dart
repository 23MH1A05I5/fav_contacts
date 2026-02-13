class Contact {
  final String name;
  final String phone;
  bool isFavorite;

  Contact({
    required this.name,
    required this.phone,
    this.isFavorite = false,
  });
}
