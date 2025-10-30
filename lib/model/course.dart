class Course {
  final String name;
  final double price;
  final String? description;
  final int duration;
  bool isSelected;

  Course({
    required this.name,
    required this.price,
    this.description,
    required this.duration,
    this.isSelected = false,
  });

  @override
  String toString() {
    return 'Course{name: $name';
  }
}
