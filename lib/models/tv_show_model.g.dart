// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tv_show_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TvShowAdapter extends TypeAdapter<TvShow> {
  @override
  final int typeId = 0;

  @override
  TvShow read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TvShow(
      id: fields[0] as int,
      title: fields[1] as String,
      price: fields[2] as double?,
      description: fields[3] as String?,
      image: fields[4] as String?,
      rating: fields[5] as double?,
      count: fields[6] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, TvShow obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.price)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.image)
      ..writeByte(5)
      ..write(obj.rating)
      ..writeByte(6)
      ..write(obj.count);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TvShowAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;

  @override
  int get hashCode => typeId.hashCode;
}
