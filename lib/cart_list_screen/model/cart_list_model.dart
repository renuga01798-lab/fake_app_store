import 'package:hive/hive.dart';
part 'cart_list_model.g.dart';

@HiveType(typeId: 1)
class CartListModel {
  @HiveField(0)
  int id;
  @HiveField(1)
  String title;
  @HiveField(2)
  double price;
  @HiveField(3)
  String description;
  @HiveField(4)
  String category;
  @HiveField(5)
  String image;
  @HiveField(6)
  String size;
  @HiveField(7)
  int quantity;
  CartListModel({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.description,
    required this.image,
    required this.quantity,
    required this.size,
  });
}
