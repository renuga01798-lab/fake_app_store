import 'package:fake_store_app/home_screen/model/product_details_model.dart';
import 'package:json_annotation/json_annotation.dart';
part 'product_details_list_model.g.dart';

@JsonSerializable()
class ProductDetailsListModel {
  final List<ProductDetailsModel> productList;
  ProductDetailsListModel({required this.productList});

  factory ProductDetailsListModel.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailsListModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductDetailsListModelToJson(this);
}
