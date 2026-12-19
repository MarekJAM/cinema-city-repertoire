// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_film.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SavedFilmAdapter extends TypeAdapter<SavedFilm> {
  @override
  final typeId = 3;

  @override
  SavedFilm read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SavedFilm(
      id: fields[0] as String,
      title: fields[1] as String,
      addedAt: fields[2] as DateTime,
      posterUrl: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, SavedFilm obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.addedAt)
      ..writeByte(3)
      ..write(obj.posterUrl);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SavedFilmAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
