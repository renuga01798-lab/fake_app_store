// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_list_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CartListModelAdapter extends TypeAdapter<CartListModel> {
  @override
  final int typeId = 1;

  @override
  CartListModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CartListModel(
      id: fields[0] as int,
      title: fields[1] as String,
      price: fields[2] as double,
      category: fields[4] as String,
      description: fields[3] as String,
      image: fields[5] as String,
      quantity: fields[7] as int,
      size: fields[6] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CartListModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.price)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.category)
      ..writeByte(5)
      ..write(obj.image)
      ..writeByte(6)
      ..write(obj.size)
      ..writeByte(7)
      ..write(obj.quantity);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CartListModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
