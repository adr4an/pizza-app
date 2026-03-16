// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pizza_entity_hive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PizzaEntityHiveAdapter extends TypeAdapter<PizzaEntityHive> {
  @override
  final int typeId = 0;

  @override
  PizzaEntityHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PizzaEntityHive(
      pizzaId: fields[0] as String,
      name: fields[1] as String,
      description: fields[2] as String,
      imgUrl: fields[3] as String,
      price: fields[4] as int,
      spicy: fields[6] as int,
      discount: fields[5] as int,
      isVeg: fields[7] as bool,
      macro: fields[8] as MacrosHive,
      rating: fields[9] as double,
    );
  }

  @override
  void write(BinaryWriter writer, PizzaEntityHive obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.pizzaId)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.imgUrl)
      ..writeByte(4)
      ..write(obj.price)
      ..writeByte(5)
      ..write(obj.discount)
      ..writeByte(6)
      ..write(obj.spicy)
      ..writeByte(7)
      ..write(obj.isVeg)
      ..writeByte(8)
      ..write(obj.macro)
      ..writeByte(9)
      ..write(obj.rating);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PizzaEntityHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MacrosAdapter extends TypeAdapter<MacrosHive> {
  @override
  final int typeId = 1;

  @override
  MacrosHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MacrosHive(
      calories: fields[1] as int,
      carbs: fields[0] as int,
      protein: fields[2] as int,
      fat: fields[3] as int,
    );
  }

  @override
  void write(BinaryWriter writer, MacrosHive obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.carbs)
      ..writeByte(1)
      ..write(obj.calories)
      ..writeByte(2)
      ..write(obj.protein)
      ..writeByte(3)
      ..write(obj.fat);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MacrosAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
