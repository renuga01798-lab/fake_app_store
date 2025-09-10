// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_details_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductDetailsListModel _$ProductDetailsListModelFromJson(
        Map<String, dynamic> json) =>
    ProductDetailsListModel(
      productList: (json['productList'] as List<dynamic>)
          .map((e) => ProductDetailsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductDetailsListModelToJson(
        ProductDetailsListModel instance) =>
    <String, dynamic>{
      'productList': instance.productList,
    };
