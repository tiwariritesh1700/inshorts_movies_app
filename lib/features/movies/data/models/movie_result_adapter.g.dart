// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_result_adapter.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MovieResultHiveAdapter extends TypeAdapter<MovieResultHive> {
  @override
  final int typeId = 0;

  @override
  MovieResultHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MovieResultHive(
      id: fields[0] as int,
      title: fields[1] as String?,
      overview: fields[2] as String?,
      posterPath: fields[3] as String?,
      backdropPath: fields[4] as String?,
      voteAverage: fields[5] as double?,
      releaseDate: fields[6] as String?,
      popularity: fields[7] as double?,
      originalLanguage: fields[8] as String?,
      genreIds: (fields[9] as List?)?.cast<int>(),
    );
  }

  @override
  void write(BinaryWriter writer, MovieResultHive obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.overview)
      ..writeByte(3)
      ..write(obj.posterPath)
      ..writeByte(4)
      ..write(obj.backdropPath)
      ..writeByte(5)
      ..write(obj.voteAverage)
      ..writeByte(6)
      ..write(obj.releaseDate)
      ..writeByte(7)
      ..write(obj.popularity)
      ..writeByte(8)
      ..write(obj.originalLanguage)
      ..writeByte(9)
      ..write(obj.genreIds);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MovieResultHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
