// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_state_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SessionStateModelAdapter extends TypeAdapter<SessionStateModel> {
  @override
  final int typeId = 1;

  @override
  SessionStateModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SessionStateModel(
      ambienceTitle: fields[0] as String,
      audioPath: fields[1] as String,
      duration: fields[2] as int,
      currentPosition: fields[3] as int,
      isPlaying: fields[4] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, SessionStateModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.ambienceTitle)
      ..writeByte(1)
      ..write(obj.audioPath)
      ..writeByte(2)
      ..write(obj.duration)
      ..writeByte(3)
      ..write(obj.currentPosition)
      ..writeByte(4)
      ..write(obj.isPlaying);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SessionStateModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
